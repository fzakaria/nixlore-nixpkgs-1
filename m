From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 14:16:02 +0000
Message-ID: <300764.rc1711552743@nixpkgs.nixlore.dev>
In-Reply-To: <300764.patch.03bdfbb4ab49@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev> <300764.patch.03bdfbb4ab49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#discussion_r1711552743
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -34,6 +34,7 @@
>  
>    # Feature flags
>  , withAlsa ? withHeadlessDeps && stdenv.isLinux # Alsa in/output supporT
> +, withAmf ? withFullDeps # AMD Media Framework video encoding

We could guard this behind `amf.meta.availableOn` as this only really makes sense for platforms for which drivers exist but there might be scenarios where the user has their own driver?
