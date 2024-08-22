From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 18:11:52 +0000
Message-ID: <331150.rc1727606589@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1727508934@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1727508934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727606589
X-GitHub-Login: Sewer56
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

We're trying to avoid build constants in the actual App as much as possible.
They're only really being used when it's desirable for package maintainers to have slightly different default runtime behaviour. Everything else is configurable at runtime.

For instance, for AppImage & Package Manager builds we add an extra message telling users to update using the System, rather than via the App. For manual installs we don't show update dialogs on the other hand.

It is possible to assign a MSBuild property other than `DefineConstants` here, or something like `AdditionalDefineConstants` that would just append to the existing constants. However at the end of the day you'll always be making some minor change. Be it adding a few characters to the build command, dropping a file, or replacing an enum value in the source to set some default behaviour at compile time.
