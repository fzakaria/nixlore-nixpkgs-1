From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: disable mitigations
Date: Sun, 22 Jun 2025 23:11:34 +0000
Message-ID: <419103.rc2160521771@nixpkgs.nixlore.dev>
In-Reply-To: <419103.patch.861c731a4519@nixpkgs.nixlore.dev>
References: <419103@nixpkgs.nixlore.dev> <419103.patch.861c731a4519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419103#discussion_r2160521771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
>      (lib.cmakeFeature "OCL_ICD_VENDORDIR" "${placeholder "out"}/etc/OpenCL/vendors")
>      # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
>      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeBool "NEO_DISABLE_MITIGATIONS" true)

Can we add a comment with https://bugs.launchpad.net/ubuntu/+source/intel-compute-runtime/+bug/2110131 ?
