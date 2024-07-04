From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-diagnostic: migrate from nodePackages
Date: Thu, 04 Jul 2024 05:05:59 +0000
Message-ID: <323500.rc1665124240@nixpkgs.nixlore.dev>
In-Reply-To: <323500.patch.65c30b34ca24@nixpkgs.nixlore.dev>
References: <323500@nixpkgs.nixlore.dev> <323500.patch.65c30b34ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323500#discussion_r1665124240
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  mkYarnPackage,
> +  fetchYarnDeps,
> +  fetchFromGitHub,
> +  nix-update-script
> +}: mkYarnPackage rec {

Please do not use mkYarnPackage, even though there is no hook for yarn yet unfortunately.
see also, https://github.com/NixOS/nixpkgs/issues/324246
