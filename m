From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:01:30 +0000
Message-ID: <318647.rc1647880620@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1647469561@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1647469561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1647880620
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,59 @@ buildDotnetModule rec {
> [...]
> -  postPatch = ''
> -    ln --force --symbolic "${lib.getExe _7zzWithOptionalUnfreeRarSupport}" src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz
> -  '';
> +  selfContainedBuild = true;
> +
> +  dotnetBuildFlags = [
> +    # Tell the app it is a distro package; affects wording in update prompts
> +    "--property:INSTALLATION_METHOD_PACKAGE_MANAGER=1"

It is a build prop, see https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632481817
