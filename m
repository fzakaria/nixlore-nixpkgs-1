From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Tue, 24 Sep 2024 17:25:26 +0000
Message-ID: <331150.rc1773753832@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1773753832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -4,24 +4,46 @@
> [...]
>  
> +  patches = [
> +    # Backport fix for NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR
> +    (fetchpatch {
> +      url = "https://github.com/Nexus-Mods/NexusMods.App/pull/1919.patch";
> +      hash = "sha256-5eSOQxvih04yFxf1Uxm1cNDcyQHul8u3yJgrtfa5Gt8=";
> +    })
> +  ];

Looks like upstream is [prepping](https://github.com/Nexus-Mods/NexusMods.App/blob/5ecef6a4a54265320c616e2a9bdbc77063353fa8/CHANGELOG.md) to release 0.6.1 _tomorrow_. If we hold off until it is released we will no longer need this patch.

EDIT: [now released](https://github.com/Nexus-Mods/NexusMods.App/releases/tag/v0.6.1)
