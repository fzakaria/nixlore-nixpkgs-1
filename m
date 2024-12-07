From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.5.4-2024-09-05 -> 1.6.0
Date: Sat, 07 Dec 2024 12:08:38 +0000
Message-ID: <362262.rc1874406234@nixpkgs.nixlore.dev>
In-Reply-To: <362262.rc1873822371@nixpkgs.nixlore.dev>
References: <362262@nixpkgs.nixlore.dev> <362262.rc1873822371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362262#discussion_r1874406234
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gyroflow/default.nix b/pkgs/applications/video/gyroflow/default.nix
> @@ -73,8 +88,8 @@ rustPlatform.buildRustPackage rec {
>  
>    # These variables are needed by gyroflow/build.rs.
>    # OPENCV_LINK_LIBS is based on the value in gyroflow/_scripts/common.just, with opencv_dnn added to fix linking.
> -  env.OPENCV_LINK_PATHS = "${opencv}/lib";
> -  env.OPENCV_LINK_LIBS = "opencv_core,opencv_calib3d,opencv_dnn,opencv_features2d,opencv_imgproc,opencv_video,opencv_flann,opencv_imgcodecs,opencv_objdetect,opencv_stitching,png";
> +  env.OPENCV_LINK_PATHS = "${opencv4}/lib";
> +  env.OPENCV_LINK_LIBS = "opencv_core,opencv_calib3d,opencv_features2d,opencv_imgproc,opencv_video,opencv_flann,opencv_dnn";

Currently `default.nix` has `env.OPENCV_LINK_LIBS = "opencv_core,opencv_calib3d,opencv_dnn,opencv_features2d,opencv_imgproc,opencv_video,opencv_flann,opencv_imgcodecs,opencv_objdetect,opencv_stitching,png";` and the comment above says that it is based on `gyroflow/_scripts/common.just` which links to all these libraries.
You change it to `env.OPENCV_LINK_LIBS = "opencv_core,opencv_calib3d,opencv_features2d,opencv_imgproc,opencv_video,opencv_flann,opencv_dnn";`. Could you either explain this change in the comment above if there is a reason to do it, or discard this change and keep this line unmodified?
