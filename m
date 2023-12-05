From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 05 Dec 2023 12:05:00 +0000
Message-ID: <264621.rc1415489922@nixpkgs.nixlore.dev>
In-Reply-To: <264621.r1764773790@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.r1764773790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1415489922
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    ];
>    nativeCheckInputs = [ gtest ];
>  
> +  # For forward compatibility with oneVPL.
> +  # To ensure the VPL backend is dispatched at runtime, export INTEL_MEDIA_RUNTIME=ONEVPL
> +  # See https://github.com/Intel-Media-SDK/MediaSDK#media-sdk-support-matrix
> +  runtimeInputs = [ oneVPL ];
> +

This means it still works on older GPUs but it uses oneVPL on newer ones, right?
