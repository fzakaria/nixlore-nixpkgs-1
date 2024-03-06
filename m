From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 06 Mar 2024 18:07:08 +0000
Message-ID: <264621.rc1514941304@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1502576216@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1502576216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1514941304
X-GitHub-Login: evanrichter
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

I keep coming back to this, hoping more of staging is present in cache.nixos.org, otherwise dependencies are failing to build for me... today it's progressing farther.

my change looks like this, removing runtimeInputs:
```nix
  postFixup = ''
    patchelf --add-needed ${libvpl}/lib/libvpl.so
  '';
```

I don't remember where I found runtimeInputs, and it doesn't seem documented. What is the actual difference between runtimeInputs and patchelf?
