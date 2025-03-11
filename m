From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Tue, 11 Mar 2025 23:01:11 +0000
Message-ID: <389107.rc1990243444@nixpkgs.nixlore.dev>
In-Reply-To: <389107.rc1990234985@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.rc1990234985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1990243444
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

> * `tauri.conf.json` is not actually guaranteed to be at `cargoRoot`

Okay, should I add a flag to allow disabling this hook then in such cases?

> * I don't think this `active` key is recognized, or at least I can't find it in the [docs](https://v2.tauri.app/plugin/updater/#tauri-configuration)

Thanks, I'll remove it. I saw it in `surrealist` and assumed it had an effect.

> * This won't work for applications that call the updater API directly to implement their own, have dynamic endpoints, etc. [gitbutler](https://github.com/NixOS/nixpkgs/blob/9058a14b36de07af5d997519980158666870c516/pkgs/by-name/gi/gitbutler/package.nix#L58-L59) is an example

Yes, there's nothing we can do for those cases in a universal sense; I don't consider that a problem when we're really just fixing the low-hanging fruit.
