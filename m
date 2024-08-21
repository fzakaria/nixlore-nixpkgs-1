From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 21 Aug 2024 10:12:33 +0000
Message-ID: <331150.rc1724803102@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1724803102
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -47,17 +47,23 @@ buildDotnetModule rec {
>    '';
>  
>    postPatch = ''
> +    # We still need this for the tests, even though we build with NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR
> +    # See https://github.com/Nexus-Mods/NexusMods.App/issues/1836
>      ln --force --symbolic "${lib.getExe _7zz}" src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz

Is there a (sane) way to symlink 7zip only for the tests without affecting the main package?

At least until https://github.com/Nexus-Mods/NexusMods.App/issues/1836 is fixed.
