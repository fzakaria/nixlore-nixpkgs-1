From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Mon, 02 Dec 2024 19:50:47 +0000
Message-ID: <360651.rc1866521678@nixpkgs.nixlore.dev>
In-Reply-To: <360651.rc1864722506@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.rc1864722506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1866521678
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -80,47 +75,33 @@ rustPlatform.buildRustPackage {
>    # Also modify tauri.conf.json so that it expects the resources at the new location
>    postPatch = ''
>      substituteInPlace ./tauri.conf.json \
> -      --replace '"distDir": "../dist",' '"distDir": "dist",' \
> -      --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
> +      --replace-fail '"frontendDist": "../dist",' '"frontendDist": "dist",' \
> +      --replace-fail '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'

> I don't get this one, what do you mean by splitting? Do you mean merging, as in making the derivation of frontend and backend into one?

Yes

> Also about cargo-tauri, maybe I will try it without this patch, but will it really work?

It has with every Tauri package i've seen

> Does cargo-tauri.hook know exactly where the build is even when the path is wrong in tauri.conf.json?

And the path won't be wrong if we let Tauri handle the big correctly (unless upstream has majorly misconfigured something)
