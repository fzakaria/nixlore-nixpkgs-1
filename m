From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use systemd notify and watchdog
Date: Sun, 05 May 2024 10:18:35 +0000
Message-ID: <309115.rc1590271577@nixpkgs.nixlore.dev>
In-Reply-To: <309115.rc1590235580@nixpkgs.nixlore.dev>
References: <309115@nixpkgs.nixlore.dev> <309115.rc1590235580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309115#discussion_r1590271577
X-GitHub-Login: NyCodeGHG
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

The go runtime prints the stack trace of all goroutines and dumps registers.
Looks like it works fine when using SIGABRT.
