From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 02:23:39 +0000
Message-ID: <289684.rc1493936916@nixpkgs.nixlore.dev>
In-Reply-To: <289684.rc1493801008@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.rc1493801008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493936916
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -51,6 +90,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
>        hash = "sha256-a6yyG0RUsQJBBNxeJsTtQSBV2lxdzz1hnTob88O+SKg=";
>      })
> +    (fetchpatch {
> +      name = "build-from-git-without-internet";
> +      url = "https://github.com/kovidgoyal/calibre/commit/4b7c79f71821e9d13edff5d04249c5decf1093a0.patch";

You are right. Done.
