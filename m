From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Sat, 14 Sep 2024 12:44:46 +0000
Message-ID: <312432.rc1759730814@nixpkgs.nixlore.dev>
In-Reply-To: <312432.patch.456029010fb4@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev> <312432.patch.456029010fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#discussion_r1759730814
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -456,214 +1047,28 @@ stdenv.mkDerivation (finalAttrs: {
>      "--target_os=${if stdenv.hostPlatform.isMinGW then "mingw64" else stdenv.hostPlatform.parsed.kernel.name}"
>      "--arch=${stdenv.hostPlatform.parsed.cpu.name}"
>      "--pkg-config=${buildPackages.pkg-config.targetPrefix}pkg-config"

I've decided to keep these flags be managed manually; without implying them from the modules eval. Rationale being that it's just a few and they're not really something you'd usually (if ever) want to touch.
