From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sun, 21 Apr 2024 02:49:10 +0000
Message-ID: <304349.rc1573546310@nixpkgs.nixlore.dev>
In-Reply-To: <304349.rc1573354510@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.rc1573354510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573546310
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -178,68 +193,181 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optionals xineramaSupport    [ libXinerama ]
> -    ++ lib.optionals xvSupport          [ libXv ]
> -    ++ lib.optionals zimgSupport        [ zimg ]
> -    ++ lib.optionals stdenv.isLinux     [ nv-codec-headers ]
> -    ++ lib.optionals stdenv.isDarwin    [ libiconv ]
> -    ++ lib.optionals stdenv.isDarwin    [ Accelerate CoreFoundation Cocoa CoreAudio MediaPlayer VideoToolbox ]
> -    ++ lib.optionals (stdenv.isDarwin && swiftSupport) [ AVFoundation CoreMedia ];
> +  ]

I would prefer something like a map for these things.
