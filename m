From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Thu, 06 Jun 2024 06:30:15 +0000
Message-ID: <317397.rc1628844459@nixpkgs.nixlore.dev>
In-Reply-To: <317397.rc1628470391@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.rc1628470391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1628844459
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10892,20 +10892,24 @@ with pkgs;
> [...]
>  
> -  inherit (callPackages ../servers/nextcloud {})
> -    nextcloud27 nextcloud28 nextcloud29;
> -
> -  nextcloud27Packages = callPackage ../servers/nextcloud/packages {
> -    apps = lib.importJSON ../servers/nextcloud/packages/27.json;
> +  nextcloud29 = nextcloud;
> +  nextcloud28 = nextcloud.overrideAttrs rec {

> We can keep the old layout and just ignore the failing github action for this PR 😉

I think I'm missing something which GH action is failing on this PR?
