From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: Use Nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 12:13:30 +0000
Message-ID: <317030.rc1625891331@nixpkgs.nixlore.dev>
In-Reply-To: <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
References: <317030@nixpkgs.nixlore.dev> <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317030#discussion_r1625891331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -16,11 +18,10 @@ stdenv.mkDerivation {
> [...]
>    # This is syslinux-6.04-pre3^1; syslinux-6.04-pre3 fails to run.
>    # Same issue here https://www.syslinux.org/archives/2019-February/026330.html
> -  src = fetchgit {
> -    url = "https://repo.or.cz/syslinux";
> -    rev = "b40487005223a78c3bb4c300ef6c436b3f6ec1f7";
> -    sha256 = "sha256-GqvRTr9mA2yRD0G0CF11x1X0jCgqV4Mh+tvE0/0yjqk=";
> -    fetchSubmodules = true;
> +  src = fetchFromRepoOrCz {

Didn't know that existed. fetchgit defaults to fetching submodules, I assume this doesnt
