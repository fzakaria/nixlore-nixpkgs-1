From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Mon, 17 Mar 2025 00:36:57 +0000
Message-ID: <389107.rc1997791486@nixpkgs.nixlore.dev>
In-Reply-To: <389107.rc1990234985@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.rc1990234985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1997791486
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -4,6 +4,18 @@
> [...]
>  export dontCargoInstall=true
>  
> +tauriDisableUpdaterHook() {
> +    echo "tauriDisableUpdaterHook"
> +
> +    @jq@ '.plugins.updater = {"active": false, "pubkey": "", "endpoints": []} |
> +        .bundle.createUpdaterArtifacts = false' \
> +        "${cargoRoot}/tauri.conf.json" | @sponge@ "${cargoRoot}/tauri.conf.json"

I checked the v1 docs and `.plugin.updater.active` is an available property: https://v1.tauri.app/v1/api/config#updaterconfig
so I've added it back in
