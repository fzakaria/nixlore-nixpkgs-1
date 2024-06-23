From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dwarfs:_0.7.5_=E2=86=92_0.9.10?=
Date: Sun, 23 Jun 2024 19:27:03 +0000
Message-ID: <321996.rc1650167948@nixpkgs.nixlore.dev>
In-Reply-To: <321996.patch.9bb686f06421@nixpkgs.nixlore.dev>
References: <321996@nixpkgs.nixlore.dev> <321996.patch.9bb686f06421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321996#discussion_r1650167948
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -90,17 +91,31 @@ stdenv.mkDerivation {
> [...]
>  
>    doCheck = true;
> -  nativeCheckInputs = [ gtest ];
> +  nativeCheckInputs = [
> +    # https://github.com/mhx/dwarfs/issues/188#issuecomment-1907574427
> +    # `dwarfs` sets C++20 as the minimum; thus the `gtest` headers, when included,
> +    # refer to symbols that only exist in `.so` files compiled with that version.
> +    (gtest.override { cxx_standard = "20"; })

This situation is kind of hokey, I guess it was too annoying to download gtest as a separate thing and move it into the build? That can be very particular with CMake.
