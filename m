From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 22 Sep 2024 08:36:30 +0000
Message-ID: <342961.rc1770206446@nixpkgs.nixlore.dev>
In-Reply-To: <342961.patch.de34497562b2@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev> <342961.patch.de34497562b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#discussion_r1770206446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
> @@ -1,26 +1,30 @@
> [...]
> +  fetchFromGitHub,
> +
> +  autoreconfHook,
> +  pkg-config,
>  
> -stdenv.mkDerivation rec {
> +  libplist,
> +  nix-update-script,

We should add [unstableGitUpdater](https://github.com/NixOS/nixpkgs/pull/105713) or nix-update-script to all the packages so they are more easily kept up to date.
I'm not quite sure what the differences between unstableGitUpdater and nix-update-script are, couldn't find some explanation easily, maybe someone more knowledgeable could help us here, but I saw both used for other unstable packages so both should be fine, I think.
