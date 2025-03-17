From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Mon, 17 Mar 2025 14:13:19 +0000
Message-ID: <390376.rc1998829781@nixpkgs.nixlore.dev>
In-Reply-To: <390376.patch.0c9c88073d52@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.patch.0c9c88073d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r1998829781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DVC_INTRINSICS_SRC=${vc_intrinsics_src}"
>      "-DCCLANG_BUILD_PREBUILDS=ON"
> -    "-DCCLANG_BUILD_PREBUILDS_DIR=${prebuilds}"
> +    "-DCCLANG_BUILD_PREBUILDS_DIR=${finalAttrs.prebuilds}"

We should probably move prebuilds into the let in
