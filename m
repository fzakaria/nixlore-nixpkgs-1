From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Thu, 02 May 2024 18:07:21 +0000
Message-ID: <308497.rc1588087911@nixpkgs.nixlore.dev>
In-Reply-To: <308497.patch.db942c10c8e8@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev> <308497.patch.db942c10c8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#discussion_r1588087911
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -151,40 +151,18 @@ stdenv.mkDerivation rec {
> [...]
>      "-Dfitsio=OFF"
> -    "-Dfortran=OFF"
>      "-Dgnuinstall=ON"
> -    "-Dimt=ON"
> -    "-Dgviz=OFF"
> -    "-Dhttp=ON"
>      "-Dmysql=OFF"
> -    "-Dodbc=OFF"

We don't want to rely on autoconfiguration here as well. If Nix build is running outside of sandbox, we don't want to let it pick up some dependencies from the system and fail the build.
