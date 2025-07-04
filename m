From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:21:58 +0000
Message-ID: <422428.rc2185492288@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.55ff63d668f5@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.55ff63d668f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185492288
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rarfile/default.nix b/pkgs/development/python-modules/rarfile/default.nix
> @@ -29,20 +29,16 @@ buildPythonPackage rec {
> [...]
> +      ''
> +        substituteInPlace rarfile.py \
> +          --replace-fail 'UNRAR_TOOL = "unrar"' 'UNRAR_TOOL = "${unrar}/bin/unrar"'
> +      ''
> +    else
> +      ''
> +        substituteInPlace rarfile.py \
> +          --replace-fail 'BSDTAR_TOOL = "bsdtar"' 'BSDTAR_TOOL = "${libarchive}/bin/bsdtar"'

Just an `ALT_TOOL` -> `BSDTAR_TOOL` change from the original.
Also, I reduced the indentation by repeating `substituteInPlace`.
