From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 18:48:50 +0000
Message-ID: <331150.rc1727652132@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1727508934@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1727508934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727652132
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -67,6 +75,26 @@ buildDotnetModule rec {
>  
>    executables = [ meta.mainProgram ];
>  
> +  # FIXME: should some of these go in dotnetTestFlags and/or dotnetFlags?
> +  dotnetBuildFlags =
> +    let
> +      # From https://nexus-mods.github.io/NexusMods.App/developers/Contributing/#for-package-maintainers
> +      # TODO: add DefineConstants support to buildDotnetModule

> I don't think there's a need to change this now unless if there's an actual need for it, as it's been done like this already it'll just generate CI churn and problems for other packagers.

I think it's still early enough in nexusmods-app's life that it shouldn't really be an issue for other downstream packagers.

Some of the issues @Sewer56 encountered while investigating https://github.com/Nexus-Mods/NexusMods.App/pull/1919 sound like they stemmed from us explicitly passing `DefineConstants` on the CLI. Long-term it may be better to have custom property groups, if so.

It's certainly easier to pass many `"-p:{}"` flags instead of joining a list of constants together using `"%3B"` (escaped `";"`)...

But I don't want to over-blow the issue; we can work with whichever implementation upstream prefers :grinning:
