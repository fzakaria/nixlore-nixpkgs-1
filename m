From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-kernel: fix and add smoke test
Date: Tue, 14 May 2024 13:41:54 +0000
Message-ID: <311507.rc1600067700@nixpkgs.nixlore.dev>
In-Reply-To: <311507.patch.0427fa64c847@nixpkgs.nixlore.dev>
References: <311507@nixpkgs.nixlore.dev> <311507.patch.0427fa64c847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311507#discussion_r1600067700
X-GitHub-Login: teto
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

so this would fail without bashInteractive ? 
I wonder if it should go through passtru.tests or in checkPhase since papermill becomes a new dependency ? without your fixes, the kernel still works but with a funky prompt ? (sry I read a bit fast)
