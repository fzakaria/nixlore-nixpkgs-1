From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Sun, 21 Jul 2024 04:53:47 +0000
Message-ID: <328791.rc1685640076@nixpkgs.nixlore.dev>
In-Reply-To: <328791.rc1685639473@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev> <328791.rc1685639473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#discussion_r1685640076
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -63,6 +63,7 @@ rec {
>      passthru = {
>        inherit targetPrefix;
>        isClang = true; # clang based cc, but bintools ld
> +      hardeningUnsupportedFlags = llvmPackages.clang.cc.hardeningUnsupportedFlagsByTargetPlatform;

Wouldn't that mean it'd potentially need to be updated later to disable other flags, whereas with the current code we can just go ahead and get rid of all the unsupported ones for the given arch at once?
