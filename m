From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 06 Dec 2023 06:31:45 +0000
Message-ID: <264621.rc1416736357@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1415489922@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1415489922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1416736357
X-GitHub-Login: evanrichter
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

yes, it only uses oneVPL at runtime if the environment variable `INTEL_MEDIA_RUNTIME` is `ONEVPL`
