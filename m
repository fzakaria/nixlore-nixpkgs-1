From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 19:35:04 +0000
Message-ID: <331150.rc1727706856@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1727706856
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -47,15 +47,23 @@ buildDotnetModule rec {
> [...]
> +  ];
> +
> +  runtimeInputs = [
> +    _7zz
> +    desktop-file-utils
>    ];
>  
>    runtimeDeps = [

Replying to https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2303296520 by @Sewer56:
> I think, per your own comment [Nexus-Mods/NexusMods.App#1866 (comment)](https://github.com/Nexus-Mods/NexusMods.App/issues/1866#issuecomment-2289524858) adding ICU might be recommended here; if it's not transitively available already.

It looks like ICU is made available _at runtime_ on the `LD_LIBRARY_PATH` by buildDotnetModule: https://github.com/NixOS/nixpkgs/blob/8fe18a3d271a7063bfe40dc82b419c41aa802951/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L187-L192

Doesn't look like it's made available at build time though (e.g. via `buildInputs` or `nativeBuildInputs`), but that might be done elsewhere :thinking:
