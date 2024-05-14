From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 19:57:45 +0000
Message-ID: <311299.rc1600575795@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1600575795
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
> [...]
> +      if value == null then "null" else
> +      if value == true then "true" else
> +      if value == false then "false" else
> +      if isInt value || isFloat value then toString value else
> +      if isString value then string value else
> +      if isAttrs value then attrs value else
> +      if isList value then list value else
> +      abort "formats.php: should never happen (value = ${value})";

`${value}` will fail to be stringified if this problem occurs, so a different error will be displayed. You should probably use something like `"should never happen: unknown value type ${builtins.typeOf value}"`
