From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayidle: Pre-emptively fix finding `wayland-scanner`
Date: Sun, 01 Sep 2024 16:27:04 +0000
Message-ID: <338845.patch.e733c0f77da2@nixpkgs.nixlore.dev>
In-Reply-To: <338845@nixpkgs.nixlore.dev>
References: <338845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338845/commits/e733c0f77da227d3af303dd66b16136297b16986
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once a new swayidle version is released this will be needed https://www.github.com/swaywm/swayidle/commit/b3f4f9c921331470ed029d8529919ffe8588e861

The pc file for `wayland-scanner` was split from `wayland` which causes
the need to `buildBuild` `pkg-config` (in the future) 921bd99.
---
 pkgs/by-name/sw/swayidle/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index 0ee08dc7ca1d..35e66bd961a2 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
   buildInputs = [ wayland wayland-protocols ]
                 ++ lib.optionals systemdSupport [ systemd ];
