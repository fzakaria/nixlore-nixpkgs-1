From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Fri, 29 Dec 2023 03:19:20 +0000
Message-ID: <270727.rc1437963881@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408517098@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408517098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1437963881
X-GitHub-Login: nikstur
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

Replaced with a separate script that you execute manually when you change the file.
