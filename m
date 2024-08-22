From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 21:19:21 +0000
Message-ID: <331150.rc1727837387@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1725958031@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1725958031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727837387
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -67,6 +73,25 @@ buildDotnetModule rec {
> [...]
> +        # Don't include upstream's 7zz binary; we use the nixpkgs version
> +        "NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR"
> +      ];
> +    in
> +    [
> +      # From https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.3/src/NexusMods.App/app.pupnet.conf#L38
> +      "--property:Version=${version}"
> +      "--property:TieredCompilation=true"

Note @GGG-KILLER previously advised against this (https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1647471954):
> This makes it so that the code is pre-compiled to the target runtime, given that we don't add the framework's RID unless it's a self-contained build, I don't recommend setting this.



...but the nexus folks claim it has some performance benefits.

I'm not sure what is meant by _"framework's RID"_ so I'm not in a position to make an educated decision.
