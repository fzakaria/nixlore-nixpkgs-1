From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: do homedir management with systemd.tmpfiles
Date: Sat, 03 Aug 2024 18:36:42 +0000
Message-ID: <332050.rc1702859195@nixpkgs.nixlore.dev>
In-Reply-To: <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
References: <332050@nixpkgs.nixlore.dev> <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332050#discussion_r1702859195
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -313,11 +313,16 @@ in
>        group = cfg.user;
>        description = "smokeping daemon user";
>        home = smokepingHome;
> -      createHome = true;
> -      # When `cfg.webService` is enabled, `nginx` requires read permissions on the home directory.
> -      homeMode = "711";

this is now also done by tmpfiles
