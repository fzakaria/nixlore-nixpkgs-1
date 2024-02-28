From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some more fixes and improvements
Date: Wed, 28 Feb 2024 21:15:00 +0000
Message-ID: <291655.rc1506673463@nixpkgs.nixlore.dev>
In-Reply-To: <291655.rc1506655418@nixpkgs.nixlore.dev>
References: <291655@nixpkgs.nixlore.dev> <291655.rc1506655418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291655#discussion_r1506673463
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -40,7 +40,7 @@
>  , withDav1d ? withHeadlessDeps # AV1 decoder (focused on speed and correctness)
>  , withDc1394 ? withFullDeps && !stdenv.isDarwin # IIDC-1394 grabbing (ieee 1394)
>  , withDrm ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # libdrm support
> -, withFdkAac ? withFullDeps && withUnfree # Fraunhofer FDK AAC de/encoder
> +, withFdkAac ? withFullDeps && (!withGPL || withUnfree) # Fraunhofer FDK AAC de/encoder

fdk-aac is not unfree by default, it only becomes unfree when GPL is enabled due to license incompatibility.
