From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 18:40:45 +0000
Message-ID: <331150.rc1727641804@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1727508934@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1727508934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727641804
X-GitHub-Login: GGG-KILLER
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

I don't think there's a need to change this now unless if there's an actual need for it, as it's been done like this already it'll just generate CI churn and problems for other packagers.

I'm just speaking on behalf of the .NET team in NixOS with relation to adding a builtin option for doing this, there's nothing inherently wrong with the way this has been done upstream, it's just not conventional so I think there's other things we can direct our effort towards.
