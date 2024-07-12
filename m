From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Fri, 12 Jul 2024 15:33:47 +0000
Message-ID: <326199.rc1676112352@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1673098039@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1673098039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1676112352
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -4,42 +4,39 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-4VkFkY4/hDfb6elOSTDia6tRJm73c1YP9nBW2dJsxsI=";
>    };
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '["pytest-runner"],' '[],'
> +    substituteInPlace src/dendropy/interop/paup.py --replace '"paup"' '"NONE"'

How about setting `env.DENDROPY_PAUP_EXECUTABLE_PATH = "NONE"` instead?
I think it is more stable than patching.
