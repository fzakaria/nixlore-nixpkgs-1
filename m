From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 09:08:44 +0000
Message-ID: <271772.rc1413031188@nixpkgs.nixlore.dev>
In-Reply-To: <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1413031188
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

to get renoise starting on aarch64-linux I had to add `libXtst` and `libXinerama` to `buildInputs` , couldn't get sound working but that could be because my kernel is x86_64, I can try tomorrow on real aarch64-linux device.

if you wait one more day, I can confirm if audio is working, otherwise we can descope current PR to just x86_64
