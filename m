From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 02:03:15 +0000
Message-ID: <318647.rc1632494257@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632494257
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,12 +39,13 @@ buildDotnetModule rec {
> [...]
> 
> -  postPatch = ''
> -    ln --force --symbolic "${lib.getExe _7zzWithOptionalUnfreeRarSupport}" src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz
> -  '';
> +  dotnetBuildFlags = [
> +    "--property:INSTALLATION_METHOD_FLATPAK=1"
> +    "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"
> +  ];

You're welcome to ignore this suggestion if you think it's overkill. Or tweak the wording.

```suggestion
  dotnetBuildFlags = [
    # Tell the app it is a distro package, e.g. affects wording in update prompts.
    # TODO: renamed to INSTALLATION_METHOD_PACKAGE_MANAGER after 0.5.1
    "--property:INSTALLATION_METHOD_FLATPAK=1"

    # Don't include upstream's 7zz binary; we want the nixpkgs version.
    "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"
  ];
```
