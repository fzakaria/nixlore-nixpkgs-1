From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Mon, 23 Jun 2025 10:43:58 +0000
Message-ID: <418688.rc2161292391@nixpkgs.nixlore.dev>
In-Reply-To: <418688.rc2160361935@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.rc2160361935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2161292391
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    echo "Trying out: $cmd1"
> +    ${python.interpreter} -c 'import ROOT; '"$cmd1"
> +
> +    # Make sure we can also load libraries via the interpreter, for example
> +    # libCore from ROOT itself. Successful load returns status code zero.
> +    cmd2='assert(ROOT.gInterpreter.Load("libCore") == 0)'
> +    echo "Trying out: $cmd2"
> +    ${python.interpreter} -c 'import ROOT; '"$cmd2"

Maybe we could load a third-party library in `passthru.tests` instead. It's also okay not to work on it until we managed to package `roottest`.
