From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Mon, 18 Mar 2024 16:09:13 +0000
Message-ID: <295946.rc1528852640@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1527187735@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1527187735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1528852640
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -7,17 +7,40 @@
> [...]
>    last = l: elemAt l ((length l) - 1);
>  in rec {
>    # [["good/relative/source/file" true] ["bad.tmpfile" false]] -> root -> path
>    filterPattern = patterns: root:
>      (name: _type:
>        let
> -        relPath = lib.removePrefix ((toString root) + "/") name;
> +        inherit (lib) filter;

[Because of this.](https://github.com/NixOS/nixpkgs/pull/295946/files#r1528851173)
