From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:01:37 +0000
Message-ID: <318647.rc1647880723@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1647469767@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1647469767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1647880723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,59 @@ buildDotnetModule rec {
> [...]
> +  selfContainedBuild = true;
> +
> +  dotnetBuildFlags = [
> +    # Tell the app it is a distro package; affects wording in update prompts
> +    "--property:INSTALLATION_METHOD_PACKAGE_MANAGER=1"
> +
> +    # Don't include upstream's 7zz binary; we use the nixpkgs version
> +    "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"

It is a build prop
