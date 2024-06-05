From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0
Date: Wed, 05 Jun 2024 13:31:10 +0000
Message-ID: <317275.rc1627793809@nixpkgs.nixlore.dev>
In-Reply-To: <317275.patch.2cc76299592f@nixpkgs.nixlore.dev>
References: <317275@nixpkgs.nixlore.dev> <317275.patch.2cc76299592f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317275#discussion_r1627793809
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2-glib/default.nix b/pkgs/development/libraries/libgit2-glib/default.nix
> @@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
>      sha256 = "EzHa2oOPTh9ZGyZFnUQSajJd52LcPNJhU6Ma+9/hgZA=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "support-libgit2-1.8.patch";
> +      url = "https://github.com/GNOME/libgit2-glib/pull/4/commits/304a8c3fae1784d665e92c1ce2143c66d7ecf47f.patch";

This patch looks insufficient compared to https://gitlab.gnome.org/GNOME/libgit2-glib/-/merge_requests/40

Also it is unmerged so we are not certain the URL will persist when/if the commit garbage collected.

And `fetchpatch2` should not be used for dynamically-generated patches – it produces unstable FODs because short git commit ids in the patch will be lengthened eventually.
