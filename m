From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Mon, 20 Oct 2025 23:46:17 +0000
Message-ID: <393891.rc2446389895@nixpkgs.nixlore.dev>
In-Reply-To: <393891.rc2445071754@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev> <393891.rc2445071754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#discussion_r2446389895
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -15,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jzsbOKMakNQ6RNMlioX088fGzFBDxOP45Atlsfm2RKg=";
>    };
>  
> +  patches = lib.optional darwinSupport ./darwinSupport.patch;

The patch should be left conditional because it changes the build from `i686-windows` to `x86_64-windows` (because macOS can no longer run 32 bit applications) and uses XNU syscalls instead of Linux syscalls.
