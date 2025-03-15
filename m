From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Sat, 15 Mar 2025 16:30:38 +0000
Message-ID: <389107.rc1997044377@nixpkgs.nixlore.dev>
In-Reply-To: <389107.rc1990234985@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.rc1990234985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1997044377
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

> Okay, should I add a flag to allow disabling this hook then in such cases?

I think just checking to see if the file is there would be fine
