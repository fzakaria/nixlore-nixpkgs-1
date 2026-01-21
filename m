From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 21 Jan 2026 13:18:14 +0000
Message-ID: <404187.rc2712541634@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2711977225@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2711977225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2712541634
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

Wouldn't put a warning be a better solution? I don't have a definitive opinion on this question but I quite don't like to hardcode things directly here because the systems that use the suwayomi-server module will have the same issue in a few months. I would advise to put a release note as well
