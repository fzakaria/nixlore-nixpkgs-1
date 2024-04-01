From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Mon, 01 Apr 2024 09:40:09 +0000
Message-ID: <299624.rc1546162874@nixpkgs.nixlore.dev>
In-Reply-To: <299624.rc1545770089@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.rc1545770089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1546162874
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>    '';
>  
>    passthru.driverPath = "/lib/libfprint-2/tod-1";
> +  passthru.needsLibfprint_1_90 = true;  # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

How about guarding it by a [`stateVersion`](https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion) check? I believe that is how the postgresql module handles possibly incompatible version upgrades.
