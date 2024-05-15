From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 09:56:15 +0000
Message-ID: <311299.rc1601335528@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600642438@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601335528
X-GitHub-Login: thenhnn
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

It still does nothing with the file in directory and returns `Fixed 0 of 1 files in 0.005 seconds`.
