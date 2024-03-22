From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 07:50:08 +0000
Message-ID: <288072.rc1535170831@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1535170831
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -6,16 +6,17 @@
>  , enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch
>  , enableVncRenderer ? false
>  , unfreeEnableDiscord ? false
> +, unfreeEnableRoms ? false
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

This change should be in it's own commit, before you add support for the unfree roms.
