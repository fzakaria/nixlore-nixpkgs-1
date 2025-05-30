From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlstarlet: fix build
Date: Fri, 30 May 2025 17:27:13 +0000
Message-ID: <412407.rc2116305971@nixpkgs.nixlore.dev>
In-Reply-To: <412407.rc2116270890@nixpkgs.nixlore.dev>
References: <412407@nixpkgs.nixlore.dev> <412407.rc2116270890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412407#discussion_r2116305971
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
> @@ -33,6 +33,11 @@ stdenv.mkDerivation rec {
>        url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
>        hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
>      })
> +    (fetchurl {

Oh, sorry, I guess we didn't write that yet.

No, most packages are not static as fetched.  The purpose of fetchpatch is to sanitize them to try to make them static.  Git repository viewers tend to generate patch content that might change over time, maybe because they include the git version used to generate the patch on the fly, or because they use short commit hashes whose length might change in future if the repository grows. For a patch that is a static file that would never change without the URL changing, like this one which points to a specific blob in a git repo, none of that is necessary.
