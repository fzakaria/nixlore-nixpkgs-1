From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use systemd notify and watchdog
Date: Sun, 05 May 2024 07:35:22 +0000
Message-ID: <309115.rc1590235580@nixpkgs.nixlore.dev>
In-Reply-To: <309115.patch.212c34f8c024@nixpkgs.nixlore.dev>
References: <309115@nixpkgs.nixlore.dev> <309115.patch.212c34f8c024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309115#discussion_r1590235580
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -96,12 +96,18 @@ in
> [...]
> +        ExecStart = lib.getExe cfg.package;
>          User = "miniflux";
>          DynamicUser = true;
>          RuntimeDirectory = "miniflux";
>          RuntimeDirectoryMode = "0750";
>          EnvironmentFile = cfg.adminCredentialsFile;
> +        WatchdogSec = 60;
> +        WatchdogSignal = "SIGKILL";

everything else looks fine here, but i do have to ask: why not stick with systemd's default of `SIGABRT` here? does miniflux not handle this well?` SIGKILL` shouldn't be really be used in most situations
