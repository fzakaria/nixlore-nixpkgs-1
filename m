From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Sun, 21 Jul 2024 04:49:10 +0000
Message-ID: <328791.rc1685639473@nixpkgs.nixlore.dev>
In-Reply-To: <328791.patch.8d709fa3c65e@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev> <328791.patch.8d709fa3c65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#discussion_r1685639473
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -63,6 +63,7 @@ rec {
>      passthru = {
>        inherit targetPrefix;
>        isClang = true; # clang based cc, but bintools ld
> +      hardeningUnsupportedFlags = llvmPackages.clang.cc.hardeningUnsupportedFlagsByTargetPlatform;

Why not use something like https://github.com/NixOS/nixpkgs/pull/326166/commits/6cef413dfc05221bbae13befbc67f4a1d6ab00b2
