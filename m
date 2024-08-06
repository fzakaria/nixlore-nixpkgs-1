From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Extended frigate
Date: Tue, 06 Aug 2024 11:50:44 +0000
Message-ID: <332689.rc1705400229@nixpkgs.nixlore.dev>
In-Reply-To: <332689.rc1705361291@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev> <332689.rc1705361291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689#discussion_r1705400229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -52,6 +52,14 @@ let
>      url = "https://github.com/openvinotoolkit/open_model_zoo/raw/master/data/dataset_classes/coco_91cl_bkgr.txt";
>      hash = "sha256-5Cj2vEiWR8Z9d2xBmVoLZuNRv4UOuxHSGZQWTJorXUQ=";
>    };
> +
> +  # Audio model
> +  # https://github.com/blakeblackshear/frigate/blob/v0.13.2/docker/main/Dockerfile#L104
> +  audio_model = fetchurl {
> +    url = "https://www.kaggle.com/api/v1/models/google/yamnet/tfLite/classification-tflite/1/download";

Looks like the URL pinnned on 0.13.x broke and they replaced it in

https://github.com/blakeblackshear/frigate/commit/18b8e1984748932fb85d178887f06829fc0de2aa
