From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Sun, 03 Dec 2023 18:36:18 +0000
Message-ID: <271476.rc1413178777@nixpkgs.nixlore.dev>
In-Reply-To: <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413178777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/001-tzdata.patch b/pkgs/by-name/ha/hare/001-tzdata.patch
> @@ -0,0 +1,28 @@
> [...]
> + def LOCALTIME_PATH: str = "/etc/localtime";
> +-def ZONEINFO_PREFIX: str = "/usr/share/zoneinfo/";
> ++def ZONEINFO_PREFIX: str = "@tzdata@/share/zoneinfo/";
> +
> + // The filepath of the system's "leap-seconds.list" file, which contains UTC/TAI
> + // leap second data.
> +-export def UTC_LEAPSECS_FILE: str = "/usr/share/zoneinfo/leap-seconds.list";
> ++export def UTC_LEAPSECS_FILE: str = "@tzdata@/share/zoneinfo/leap-seconds.list";

We need to wait for https://github.com/NixOS/nixpkgs/pull/265124 for this to work https://nixpk.gs/pr-tracker.html?pr=265124
