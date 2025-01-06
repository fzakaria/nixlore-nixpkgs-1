From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbkvm: 0.1.0 -> 0.2.0
Date: Mon, 06 Jan 2025 09:47:21 +0000
Message-ID: <371137.rc1903932914@nixpkgs.nixlore.dev>
In-Reply-To: <371137.rc1903573365@nixpkgs.nixlore.dev>
References: <371137@nixpkgs.nixlore.dev> <371137.rc1903573365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371137#discussion_r1903932914
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
> @@ -11,15 +11,16 @@
> [...]
>    wrapGAppsHook3,
>  }:
>  
>  let
> -  version = "0.1.0";
> +  version = "0.2.0";
>  
>    src = fetchzip {

I elaborate on this in the original PR that added this package: #369115.

While I did manage to build this from source, only the release tarballs include pre-built vendored firmware for the USBKVM device. When you build the firmware from source it's not tested and can lead to users soft-bricking their device.

As a result, it seems best we instead use the pre-built and tested release tarballs. This has also been kindly requested by the original author of this package. I have offered to (as an option) also allow this package to be built from the git source, but I'm not sure whether this added complexity in the package definition is warranted.
