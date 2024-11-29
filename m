From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Fri, 29 Nov 2024 18:17:40 +0000
Message-ID: <360174.rc1863836650@nixpkgs.nixlore.dev>
In-Reply-To: <360174.patch.cd8b3d654d3f@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.patch.cd8b3d654d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1863836650
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -59,8 +59,14 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  # TODO: remove SDK 8; StrawberryShake currently needs it
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      sdk_8_0

this really should be documented or checked, but it'll use the `dotnet` CLI from the one at the head of the list, so generally it's a good idea to put the newest one first.

Also, have you tried with just runtime_8_0?  I'm curious if that works.
