From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Thu, 22 Jan 2026 08:56:44 +0000
Message-ID: <404187.rc2715924432@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2711977225@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2711977225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2715924432
X-GitHub-Login: RatCornu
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

Oh sorry I know state version but I misread for a variable (that probably doesn't exist).

In this case it's fine for me, but what to do for people that would like to update the storage location of their configuration?
