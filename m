From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] local-ai: better defaults and smaller closure size
Date: Sun, 07 Apr 2024 19:54:30 +0000
Message-ID: <302350.rc1555050981@nixpkgs.nixlore.dev>
In-Reply-To: <302350.rc1555018139@nixpkgs.nixlore.dev>
References: <302350@nixpkgs.nixlore.dev> <302350.rc1555018139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302350#discussion_r1555050981
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -468,7 +475,7 @@ let
>      postFixup = ''
>        wrapProgram $out/bin/${pname} \
>      '' + lib.optionalString with_cublas ''
> -      --prefix LD_LIBRARY_PATH : "${cudaPackages.libcublas}/lib:${cudaPackages.cuda_cudart}/lib:/run/opengl-driver/lib" \
> +      --prefix LD_LIBRARY_PATH : "${lib.getLib libcublas}/lib:${cuda_cudart}/lib:/run/opengl-driver/lib" \

Thanks, I added your proposals in an additional commit.
