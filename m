From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] openvdb: fix build on macOS
Date: Mon, 24 Mar 2025 10:35:01 +0000
Message-ID: <392675.patch.23665d170971@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/23665d1709713960c48e1acc4113f123a774ec5c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvdb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
index ff662ed440d7..3fc4804732b1 100644
--- a/pkgs/development/libraries/openvdb/default.nix
+++ b/pkgs/development/libraries/openvdb/default.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
     "-DOPENVDB_BUILD_NANOVDB=ON"
   ];
 
+  # Fixes clang build
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-missing-template-arg-list-after-template-kw"
+  ];
+
   postFixup = ''
     substituteInPlace $dev/lib/cmake/OpenVDB/FindOpenVDB.cmake \
       --replace \''${OPENVDB_LIBRARYDIR} $out/lib \
