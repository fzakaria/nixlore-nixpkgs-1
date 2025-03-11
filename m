From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Tue, 11 Mar 2025 22:50:33 +0000
Message-ID: <389107.rc1990231479@nixpkgs.nixlore.dev>
In-Reply-To: <389107.patch.bfb992bf0692@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.patch.bfb992bf0692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1990231479
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -24,6 +26,9 @@ makeSetupHook {
>      inherit targetSubdirectory;
>      inherit (rust.envVars) rustHostPlatformSpec setEnv;
>  
> +    jq = lib.getExe jq;
> +    sponge = lib.getExe' moreutils "sponge";

I'd prefer these in the `propagatedBuildInputs` like `cargo{,-tauri}`
