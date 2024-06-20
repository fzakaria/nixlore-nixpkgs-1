From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 12:06:26 +0000
Message-ID: <318647.rc1647469561@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1647469561
X-GitHub-Login: GGG-KILLER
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

This looks like an env var, shouldn't it be set in the wrapper instead of here?
