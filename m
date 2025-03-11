From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Tue, 11 Mar 2025 23:02:20 +0000
Message-ID: <389107.rc1990245079@nixpkgs.nixlore.dev>
In-Reply-To: <389107.rc1990231479@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.rc1990231479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r1990245079
X-GitHub-Login: eclairevoyant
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

That will propagate it into downstream build expressions, which I didn't believe was necessary. Propagating cargo and cargo-tauri does make sense, since... those are the tools you're building with.

I used this approach based on what I've seen in other hooks, e.g. `pkgs/build-support/dart/build-dart-application/hooks/default.nix`.

Also, propagating deps unnecessarily makes it harder for dependent packages to exclude said dependencies if needed.
