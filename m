From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 00:54:36 +0000
Message-ID: <318647.rc1632468915@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632438633@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632438633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632468915
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -51,9 +51,12 @@ buildDotnetModule rec {
>      ln --force --symbolic "${lib.getExe _7zzWithOptionalUnfreeRarSupport}" src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz
>    '';
>  
> +  NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR = 1; # Use nixpkgs 7zz executable

According to [this](https://stackoverflow.com/a/27719330/96588), yes. Update: I've added it to build-time properties since [that seems to be where it lives](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.1/Directory.Build.props#L17C17-L17C51).
