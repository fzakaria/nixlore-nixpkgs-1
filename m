From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Wed, 29 Nov 2023 15:02:02 +0000
Message-ID: <270429.rc1409417224@nixpkgs.nixlore.dev>
In-Reply-To: <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1409417224
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -27,6 +27,7 @@
>    # Feature flags
>  , withAlsa ? withHeadlessDeps && stdenv.isLinux # Alsa in/output supporT
>  , withAom ? withFullDeps # AV1 reference encoder
> +, withAribcaption ? withFullDeps && lib.versionAtLeast version "6.1" # Portable ARIB STD-B24 Caption Decoder/Renderer

```suggestion
, withAribcaption ? withFullDeps && lib.versionAtLeast version "6.1" # ARIB STD-B24 Caption Decoder/Renderer
```

"portable" is irrelevant here
