From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: set arch for aarch64
Date: Mon, 25 Nov 2024 22:47:03 +0000
Message-ID: <359046.rc1857440315@nixpkgs.nixlore.dev>
In-Reply-To: <359046.patch.45556cbdb8eb@nixpkgs.nixlore.dev>
References: <359046@nixpkgs.nixlore.dev> <359046.patch.45556cbdb8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359046#discussion_r1857440315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -37,9 +37,11 @@ let
> [...]
> -    else if stdenv.hostPlatform.isx86_32
> -      then "i386"
> -      else null;
> +  else if stdenv.hostPlatform.isx86_32
> +    then "i386"
> +  else if stdenv.hostPlatform.isAarch64
> +    then "aarch64"
> +  else null;

I’m surprised if upstream don’t keep a table of this? We could import the one from https://gitlab.alpinelinux.org/alpine/aports/-/blob/2bc34b92a09c9deea031fff31211829da10c0176/main/musl/APKBUILD#L91-103 and `{ … }.${stdenv.hostPlatform.parsed.cpu.name} or null` or something if we wanted to future‐proof this a bit. We do declare an awful lot in `meta.platforms`, after all. (Not a blocker, though.)
