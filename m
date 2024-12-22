From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Sun, 22 Dec 2024 18:09:35 +0000
Message-ID: <366855.rc1895013397@nixpkgs.nixlore.dev>
In-Reply-To: <366855.rc1895004845@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.rc1895004845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1895013397
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  gnum4,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "nvidia-modprobe";
> +  version = "550.54.14";

I just left it as-is for now. Generally, you'd want to package the latest minor/patch for every major version, as the major versions indicate device compatibility. However, that's kind of difficult to do in nixpkgs without special packaging infrastructure like for the drivers.
