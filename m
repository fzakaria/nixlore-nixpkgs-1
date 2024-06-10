From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg, ffmpeg_5: add patches for several CVEs
Date: Mon, 10 Jun 2024 22:49:43 +0000
Message-ID: <318912.rc1633926180@nixpkgs.nixlore.dev>
In-Reply-To: <318912.rc1633922675@nixpkgs.nixlore.dev>
References: <318912@nixpkgs.nixlore.dev> <318912.rc1633922675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318912#discussion_r1633926180
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -395,22 +395,22 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace /usr/local/lib/frei0r-1 ${frei0r}/lib/frei0r-1
>    '';
>  
> -  patches = map (patch: fetchpatch2 patch) ([ ]

But then I'd need to repeat the whole `optionals (lib.versionAtLeast version "5" && lib.versionOlder version "6")` stuff for the non-fetchpatched patches
