From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Sun, 21 Jul 2024 13:03:54 +0000
Message-ID: <328791.rc1685735128@nixpkgs.nixlore.dev>
In-Reply-To: <328791.patch.a29984eb37d0@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev> <328791.patch.a29984eb37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#discussion_r1685735128
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
> @@ -22,6 +22,10 @@ let
>        inherit (pkgs)
>          stdenv
>          runCommand wrapBintoolsWith wrapCCWith;
> +
> +      # For hardeningUnsupportedFlagsByTargetPlatform
> +      llvmPackages = pkgs."llvmPackages_${llvmVersion}";

Wouldn't it make more sense to directly pass `llvmPackages` as the argument to `makeNdkPkgs`?
