From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 13 Mar 2024 17:28:06 +0000
Message-ID: <264621.rc1523660605@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1502576216@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1502576216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1523660605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
>    ];
>    nativeCheckInputs = [ gtest ];
>  
> +  # For forward compatibility with oneVPL.
> +  # To ensure the VPL backend is dispatched at runtime, export INTEL_MEDIA_RUNTIME=ONEVPL
> +  # See https://github.com/Intel-Media-SDK/MediaSDK#media-sdk-support-matrix
> +  runtimeInputs = [ libvpl ];

> EDIT 2: using libvpl from #291559 and `hardware.opengl.extraPackages = [ pkgs.onevpl-intel-gpu ];` I can use this PR's ffmpeg-full `withVpl = true;` with an **unmodified intel-media-sdk**.

This is how it should work. `onevpl-intel-gpu` is a driver package and should be installed to the global driver path by the user.

That's how all other hardware-dependant accelerator APIs work in Nixpkgs.
