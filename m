From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Extended frigate
Date: Tue, 06 Aug 2024 11:25:49 +0000
Message-ID: <332689.rc1705370818@nixpkgs.nixlore.dev>
In-Reply-To: <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev> <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689#discussion_r1705370818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -387,6 +391,30 @@ in
> [...]
> +      ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '/var/cache/frigate' 0700 frigate frigate - -"
> +      "d '/dev/shm/logs/frigate' 0700 frigate frigate - -"
> +      "d '/dev/shm/logs/go2rtc' 0700 frigate frigate - -"
> +      "d '/dev/shm/logs/nginx' 0700 frigate frigate - -"

Can you explain why these are required? Where are they referenced?
