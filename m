From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlstarlet: fix build
Date: Sat, 31 May 2025 11:01:38 +0000
Message-ID: <412407.rc2117706698@nixpkgs.nixlore.dev>
In-Reply-To: <412407.rc2116270890@nixpkgs.nixlore.dev>
References: <412407@nixpkgs.nixlore.dev> <412407.rc2116270890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412407#discussion_r2117706698
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
> @@ -33,6 +33,11 @@ stdenv.mkDerivation rec {
>        url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
>        hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
>      })
> +    (fetchurl {

Yes, typically the only reason to use `fetchpatch*` is to avoid the hash changing from time to time, as it happens when fetching commits from GitHub, GitLab, etc.  (Sometimes you can also use other `fetchpatch*` features that modify the patch.)
