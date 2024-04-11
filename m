From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: add support for MPEG-5 EVC en/decoding
Date: Thu, 11 Apr 2024 13:42:15 +0000
Message-ID: <303165.rc1561045730@nixpkgs.nixlore.dev>
In-Reply-To: <303165.rc1560342315@nixpkgs.nixlore.dev>
References: <303165@nixpkgs.nixlore.dev> <303165.rc1560342315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303165#discussion_r1561045730
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -112,6 +112,8 @@
>  , withXcbShape ? withFullDeps # X11 grabbing shape rendering
>  , withXcbShm ? withFullDeps # X11 grabbing shm communication
>  , withXcbxfixes ? withFullDeps # X11 grabbing mouse rendering
> +, withXevd ? withFullDeps && lib.versionAtLeast version "7" # MPEG-5 EVC decoding
> +, withXeve ? withFullDeps && lib.versionAtLeast version "7" # MPEG-5 EVC encoding

Nope, should be fine in that case. EVC support is one of the main features of ffmpeg v7, so we should ideally have this enabled.
