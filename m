From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Thu, 22 Jan 2026 09:50:29 +0000
Message-ID: <404187.rc2716137279@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2711977225@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2711977225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2716137279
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

We should probably leave a release note for that. Gonna do that once I'm home later today!
