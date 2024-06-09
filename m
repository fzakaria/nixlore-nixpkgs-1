From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjxl is missing the devtools
Date: Sun, 09 Jun 2024 12:42:02 +0000
Message-ID: <318515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318515
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [libjxl](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/libraries/libjxl/default.nix) package isn't set to build with JPEGXL_ENABLE_DEVTOOLS leaving us without the butteraugli_main, decode_and_encode, display_to_hlg, exr_to_pq, pq_to_hlg, render_hlg, local_tone_map, tone_map, texture_to_cube, generate_lut_template, ssimulacra_main, ssimulacra2, xyb_range, jxl_from_tree and icc_simplify binaries: https://github.com/libjxl/libjxl/blob/main/tools/CMakeLists.txt#L176

Could these be made available as part of the package or separately like Debian and Fedora?
https://manpages.debian.org/experimental/libjxl-devtools/index.html
https://packages.fedoraproject.org/pkgs/jpegxl/libjxl-devtools/

butteraugli and ssimulacra2 in particularly would otherwise need separate packaging when using in scripts like https://github.com/MegaByte/jpegultrascan .

Maintainer: @nh2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318515
