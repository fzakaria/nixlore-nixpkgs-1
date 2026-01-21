From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 21 Jan 2026 12:04:12 +0000
Message-ID: <404187.rc2712274379@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2711977225@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2711977225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2712274379
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -15,6 +15,30 @@ let
> [...]
> +  );
> +
> +  is2605 = lib.versionAtLeast config.system.stateVersion "26.05";
> +  serverConf =
> +    if is2605 then
> +      "${cfg.dataDir}/server.conf"
> +    else
> +      "${cfg.dataDir}/.local/share/Tachidesk/server.conf";

This fixes an issue in the nixos module. Due to the way the server package is wrapped, the `-jar` argument came before the `-Dsuwayomi.tachidesk.config.server.rootDir` argument; discarding it entirely. 

Since we don't want to break systems that already have the suwayomi-server nixos module set up, we're checking for the state version of the system and only applying the argument through `JAVA_TOOL_OPTIONS` on 26.05+

TLDR: `rootDir` didn't do anything previously due to how the nix package works but this fixes it.
