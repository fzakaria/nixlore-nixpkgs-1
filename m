From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 08:44:29 +0000
Message-ID: <311299.rc1601216135@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600642438@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601216135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
> [...]
> +    string = value: "'${escapePHP value}'";
> +
> +    listContent = values: concatStringsSep ", " (map toPHP values);
> +    list = values: "[" + (listContent values) + "]";
> +
> +    attrsContent = values: pipe values [
> +      (mapAttrsToList (k: v: "${toPHP k} => ${toPHP v}"))
> +      (concatStringsSep ", ")

php-cs-fixer should be fine. Or alternately, you could do a minimal formatting for legibility by hand by tracking indentation level of the printed value.
