From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Tue, 11 Mar 2025 22:55:32 +0000
Message-ID: <389107.rc1990234985@nixpkgs.nixlore.dev>
In-Reply-To: <389107.patch.bfb992bf0692@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.patch.bfb992bf0692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1990234985
X-GitHub-Login: getchoo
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

I like the idea here but there are a few problems I see

- `tauri.conf.json` is not actually guaranteed to be at `cargoRoot`
- I don't think this `active` key is recognized, or at least I can't find it in the [docs](https://v2.tauri.app/plugin/updater/#tauri-configuration)
- This won't work for applications that call the updater API directly to implement their own, have dynamic endpoints, etc. [gitbutler](https://github.com/NixOS/nixpkgs/blob/9058a14b36de07af5d997519980158666870c516/pkgs/by-name/gi/gitbutler/package.nix#L58-L59) is an example
