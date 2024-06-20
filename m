From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 12:08:47 +0000
Message-ID: <318647.rc1647472123@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1647472123
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,59 @@ buildDotnetModule rec {
> [...]
> +    # Don't include upstream's 7zz binary; we use the nixpkgs version
> +    "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"
> +
> +    # From https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.2/src/NexusMods.App/app.pupnet.conf#L39
> +    "--property:Version=${version}"
> +    "--property:TieredCompilation=true"
> +    "--property:PublishReadyToRun=true"
> +    "--property:PublishSingleFile=true"

This makes it so that the end program is only a single file, but considering we're in Nix land and not just passing around a link to download the program, it is unnecessary.
