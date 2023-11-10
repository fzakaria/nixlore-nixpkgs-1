From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] encfs,grass,mayavi,aggdraw,vorbis-tools: fix builds on staging-next
Date: Fri, 10 Nov 2023 14:54:53 +0000
Message-ID: <266681.rc1389503679@nixpkgs.nixlore.dev>
In-Reply-To: <266681.patch.7ba619345c24@nixpkgs.nixlore.dev>
References: <266681@nixpkgs.nixlore.dev> <266681.patch.7ba619345c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266681#discussion_r1389503679
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vorbis-tools/default.nix b/pkgs/applications/audio/vorbis-tools/default.nix
> @@ -11,8 +11,18 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ libogg libvorbis libao curl speex flac ];
> +  buildInputs = [ libogg libvorbis libao curl speex flac ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv ];
>  
>    env = lib.optionalAttrs stdenv.cc.isClang {

Probably revert this naive `env.NIX_CFLAGS_COMPILE` fix.
