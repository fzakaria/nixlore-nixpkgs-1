From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Thu, 07 Mar 2024 22:48:08 +0000
Message-ID: <264621.rc1516937616@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1502576216@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1502576216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1516937616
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

reading the intel-media-sdk compatibility chart again I'm pretty sure I needed to patchelf onevpl-intel-gpu's libmfx-gen.so onto intel-media-sdk's libmfx.so so it can find it at runtime if directed. [This line in intel-media-sdk](https://github.com/Intel-Media-SDK/MediaSDK/blob/7a72de33a15d6e7cdb842b12b901a003f7154f0a/api/mfx_dispatch/linux/mfxloader.cpp#L194) is clearly trying to load libmfx-gen.so which is not provided by libvpl, but by onevpl-intel-gpu.

@Atemu This raises the closure size of intel-media-sdk (and ffmpeg, if withMfx or withVpl are set) by 10.6MB.

I'm not exactly sure how to test this fallback mechanism in isolation, but I've tried the following with success:
1. use this PR's intel-media-sdk and ffmpeg-full (with no overrides)
2. use ffmpeg to encode using a qsv backend without `INTEL_MEDIA_RUNTIME` set
3. use ffmpeg to encode using a qsv backend with `INTEL_MEDIA_RUNTIME=ONEVPL`
4. check with `intel_gpu_top` that it is in fact using the gpu for both encodes

EDIT: then again, not using intel-media-sdk from this PR, the same "tests" succeed also. I don't think there's a way to know for sure if the legacy backend or the vpl backend is being used by intel-media-sdk.

I now tried this PR's ffmpeg-full (`withVpl = true;` this time) with intel-media-sdk from nixos 23.11 and was able to encode using av1_qsv, as long at `ONEVPL_SEARCH_PATH` contained a path to onevpl-intel-gpu such as `lib.strings.makeLibraryPath (with pkgs; [onevpl-intel-gpu])`

EDIT 2: using libvpl from #291559 and `hardware.opengl.extraPackages = [ pkgs.onevpl-intel-gpu ];` I can use this PR's ffmpeg-full `withVpl = true;` with an **unmodified intel-media-sdk**.

That said, I know @Atemu is concerned with closure size. Should I just drop the intel-media-sdk forward-compat trick that [intel recommends](https://github.com/Intel-Media-SDK/MediaSDK/tree/7a72de33a15d6e7cdb842b12b901a003f7154f0a?tab=readme-ov-file#media-sdk-support-matrix)? The forward compat is still possible but users would have to set `INTEL_MEDIA_RUNTIME=ONEVPL` and the appropriate `ONEVPL_SEARCH_PATH`. But I think the vast majority of users would rather have 10MB back.
