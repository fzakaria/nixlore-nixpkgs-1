From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Wed, 14 May 2025 01:30:26 +0000
Message-ID: <406716.rc2087876989@nixpkgs.nixlore.dev>
In-Reply-To: <406716.rc2087857689@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev> <406716.rc2087857689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#discussion_r2087876989
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -323,15 +323,13 @@ buildPythonPackage rec {
> [...]
> -        --replace-fail "/opt/rocm" "${rocmtoolkit_joined}" \
>          --replace-fail "hcc/include" "hip/include" \
>          --replace-fail "rocblas/include" "include/rocblas" \
>          --replace-fail "hipsparse/include" "include/hipsparse"
>  
>        # Doesn't pick up the environment variable?
>        substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
>          --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}" \

Removed "\\"
