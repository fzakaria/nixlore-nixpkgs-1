From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 08:18:37 +0000
Message-ID: <270727.rc1408908205@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408517098@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408517098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408908205
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -62,6 +62,21 @@ let
> [...]
> +    {
> +      nativeBuildInputs = with pkgs; [ black ruff mypy ];
> +      buildInputs = [ pkgs.python3 ];
> +    } ''
> +    install ${./build-composefs-dump.py} $out
> +    patchShebangs --host $out
> +
> +    black --check --diff $out

Maybe some passthru attribute that has the linters in `.tests`. Than it also doesn't bloat up the build closure.
