From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use systemd notify and watchdog
Date: Sun, 05 May 2024 09:53:58 +0000
Message-ID: <309115.rc1590267277@nixpkgs.nixlore.dev>
In-Reply-To: <309115.rc1590235580@nixpkgs.nixlore.dev>
References: <309115@nixpkgs.nixlore.dev> <309115.rc1590235580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309115#discussion_r1590267277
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

I copied this from upstreams systemd unit: https://github.com/miniflux/v2/blob/a631bd527d73b5b8d8e85343a1d5fe438e89dad7/packaging/systemd/miniflux.service#L26
I don't know how it behaves when using SIGABRT, I'll have a look.
