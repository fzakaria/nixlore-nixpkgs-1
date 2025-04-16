From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudlog: fix QSL images, SSTV scans, and awards JSON files
Date: Wed, 16 Apr 2025 16:25:20 +0000
Message-ID: <399257.rc2047297830@nixpkgs.nixlore.dev>
In-Reply-To: <399257.patch.c79c23b4ab3d@nixpkgs.nixlore.dev>
References: <399257@nixpkgs.nixlore.dev> <399257.patch.c79c23b4ab3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399257#discussion_r2047297830
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -507,8 +507,11 @@ in
>            "d ${cfg.dataDir}/uploads        0750 ${cfg.user} ${group} - -"
>            "d ${cfg.dataDir}/backup         0750 ${cfg.user} ${group} - -"
>            "d ${cfg.dataDir}/logbook        0750 ${cfg.user} ${group} - -"
> +          "d ${cfg.dataDir}/assets         0750 ${cfg.user} ${group} - -"

I'm not familiar with `tmpfiles.d`, but I noticed that without this line the system generated only the `assets` folder and not the necessary nested folders on the following lines. With this extra line we have the desired outcome.
