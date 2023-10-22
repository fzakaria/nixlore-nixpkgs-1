From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Sun, 22 Oct 2023 19:55:33 +0000
Message-ID: <262798.rc1367961180@nixpkgs.nixlore.dev>
In-Reply-To: <262798.patch.977784c08e7a@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev> <262798.patch.977784c08e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#discussion_r1367961180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/rocprofiler/default.nix b/pkgs/development/rocm-modules/5/rocprofiler/default.nix
> @@ -79,16 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace "\$ROCM_DIR/lib/rocprofiler" "\$ROCPROFILER_DIR/lib/rocprofiler" \
> +      --replace "\$ROCM_DIR/libexec/rocprofiler" "\$ROCPROFILER_DIR/libexec/rocprofiler"
> +
> +    substituteInPlace tests-v2/featuretests/profiler/CMakeLists.txt \
> +      --replace "--build-id=sha1" "--build-id=sha1 --rocm-path=${clr} --rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode"
> +
> +    substituteInPlace test/CMakeLists.txt \
> +      --replace "\''${ROCM_ROOT_DIR}/amdgcn/bitcode" "${rocm-device-libs}/amdgcn/bitcode"

not sure if a patch would be easier to manage
