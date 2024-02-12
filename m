From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 12 Feb 2024 22:10:25 +0000
Message-ID: <288269.rc1486841233@nixpkgs.nixlore.dev>
In-Reply-To: <288269.rc1486084570@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev> <288269.rc1486084570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#discussion_r1486841233
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localai/package.nix b/pkgs/by-name/lo/localai/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +, onnxruntime
> +, cmake
> +, buildGoModule
> +, pkg-config
> +, cudaPackages
> +, makeWrapper
> +, runCommand
> +, buildType ? ""

Possibles values are defined here:
https://github.com/mudler/LocalAI/blob/master/docs/content/docs/getting-started/build.md?plain=1#L86

this derivation handles following buildTypes: "" "cublas" "openblas"
Not supported is: "hipblas" "clblas" "szcl_f16" "szcl_f32" "metal"
