From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 19:52:48 +0000
Message-ID: <271772.rc1413195927@nixpkgs.nixlore.dev>
In-Reply-To: <271772.rc1413031188@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.rc1413031188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1413195927
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -7,26 +7,32 @@
> [...]
> +      urlVersion = lib.replaceStrings [ "." ] [ "_" ] version;
> +    in fetchurl {
> +      url =
> +        "https://files.renoise.com/demo/Renoise_${urlVersion}_Demo_Linux_${platform.archSuffix}.tar.gz";
> +      hash = platform.hash;
> +    };
>  
>    buildInputs = [ alsa-lib libjack2 libX11 libXcursor libXext libXrandr ];

i do not have access to push to this PR :-)

Sound is working, although I had to change audio device and disable CPU limiter.

you need to add to `buildInputs` `[ libXtst libXinerama pipewire ]`
