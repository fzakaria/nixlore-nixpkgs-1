From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 04 Sep 2024 07:39:25 +0000
Message-ID: <302959.rc1743228495@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1743228495
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -1,38 +1,90 @@
> [...]
> -, stdenv
> -, fetchFromGitLab
> -, gitUpdater
> +{
> +  callPackage,
> +  lib,
> +  autoreconfHook,
> +  systemd,

Could `systemdMinimal` make sense for `erhercat`? Using `systemdMinimal` shrinks the closure of the derivation and allows it to be more space efficient in bare bones images or containers. There is precedent in other libraries. Just search this repo for `systemdMinimal`.

(I don't think ethercat in a container makes too much sense though. 😅)
