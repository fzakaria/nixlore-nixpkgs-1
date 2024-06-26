From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Wed, 26 Jun 2024 22:06:05 +0000
Message-ID: <322724.rc1655575371@nixpkgs.nixlore.dev>
In-Reply-To: <322724.patch.6c65f6f138f7@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev> <322724.patch.6c65f6f138f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#discussion_r1655575371
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -39,7 +39,7 @@
>  , withAribcaption ? withFullDeps && lib.versionAtLeast version "6.1" # ARIB STD-B24 Caption Decoder/Renderer
>  , withAss ? withHeadlessDeps && stdenv.hostPlatform == stdenv.buildPlatform # (Advanced) SubStation Alpha subtitle rendering
>  , withAudioToolbox ? withHeadlessDeps && stdenv.isDarwin # Apple AudioToolbox
> -, withAvFoundation ? withHeadlessDeps && stdenv.isDarwin # Apple AVFoundation framework
> +, withAvFoundation ? withHeadlessDeps && stdenv.isDarwin && !(lib.versionAtLeast version "7" && stdenv.hostPlatform.isx86) # Apple AVFoundation framework

Again, a comment briefly describing the current situation would be great.
