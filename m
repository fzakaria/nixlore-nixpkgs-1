From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Mon, 13 May 2024 14:03:03 +0000
Message-ID: <311299.rc1598533034@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1598533034
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,68 @@ rec {
> [...]
> +      if isInt value || isFloat value then toString value else
> +      if isString value then string value else
> +      if isAttrs value then attrs value else
> +      if isList value then list value else
> +      abort "formats.php: should never happen (value = ${value})";
> +
> +    escapePHP = escape [ "\\" "\"" ];
> +    string = value: "\"${escapePHP value}\"";

Why a double quote? This means that `${foo}`, `{$foo}` and `$foo` are substitutable.
