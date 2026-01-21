From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 21 Jan 2026 13:24:21 +0000
Message-ID: <404187.rc2712564417@nixpkgs.nixlore.dev>
In-Reply-To: <404187.rc2711977225@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.rc2711977225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2712564417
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

I think you misunderstand how the state version works.. Here's an excerpt:

> For example, if NixOS version XX.YY ships with AwesomeDB version N by default, and is then
        upgraded to version XX.YY+1, which ships AwesomeDB version N+1, the existing databases
        may no longer be compatible, causing applications to fail, or even leading to data loss.
>
> The `stateVersion` mechanism avoids this situation by making the default version of such packages
        conditional on the first version of NixOS you've installed (encoded in `stateVersion`), instead of
        simply always using the latest one.

https://search.nixos.org/options?channel=unstable&show=system.stateVersion&query=stateVersion
