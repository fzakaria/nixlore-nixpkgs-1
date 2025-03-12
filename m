From: "Uncorrupt3318" <Uncorrupt3318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Wed, 12 Mar 2025 22:58:30 +0000
Message-ID: <389107.rc1992406292@nixpkgs.nixlore.dev>
In-Reply-To: <389107.rc1990234985@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.rc1990234985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1992406292
X-GitHub-Login: Uncorrupt3318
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

Would it be a good idea to set a variable? If you need the hook, you set the variable to `tauri.conf.json` path. If the variable is not set, it ignores the hook, and you can use whatever other workaround you need for applications using the API.
