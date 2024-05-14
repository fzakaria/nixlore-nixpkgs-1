From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-kernel: fix and add smoke test
Date: Tue, 14 May 2024 22:48:27 +0000
Message-ID: <311507.rc1600753014@nixpkgs.nixlore.dev>
In-Reply-To: <311507.rc1600067700@nixpkgs.nixlore.dev>
References: <311507@nixpkgs.nixlore.dev> <311507.rc1600067700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311507#discussion_r1600753014
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bash-kernel/default.nix b/pkgs/development/python-modules/bash-kernel/default.nix
> @@ -45,8 +45,16 @@ buildPythonPackage rec {
> [...]
> +    # Create a JUPYTER_PATH with the kernelspec
> +    export JUPYTER_PATH=$(mktemp -d)
> +    mkdir -p $JUPYTER_PATH/kernels/bash
> +    echo '{ "language": "bash", "argv": [ "${python}/bin/python", "-m", "bash_kernel", "-f", "{connection_file}" ] }' > $JUPYTER_PATH/kernels/bash/kernel.json
> +
> +    # Evaluate a test notebook with papermill
> +    cd $(mktemp -d)
> +    ${python.withPackages (ps: [ps.papermill])}/bin/papermill --kernel bash ${./test.ipynb} out.ipynb

The kernel is totally broken without `bashInteractive`. It crashes right away with an error about being unable to parse the prompt.

I don't know about the current best practices regarding `passthru.tests`. It seems like a good idea to always run a smoke check to prevent regressions like the one we currently have.

If we do the `checkPhase` option, Papermill would only be a build-time dependency right? So users getting it from the Nixpkgs cache wouldn't experience any change.
