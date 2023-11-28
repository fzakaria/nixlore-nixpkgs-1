From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 22:58:59 +0000
Message-ID: <270727.rc1408517098@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408517098
X-GitHub-Login: SuperSandro2000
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

Please remove all the linters. A bump of any of those should not fail to build the script or trigger a rebuild.
