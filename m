From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dump1090: fix build with GCC 14
Date: Fri, 13 Dec 2024 07:10:01 +0000
Message-ID: <364821.patch.2f8f771c7a07@nixpkgs.nixlore.dev>
In-Reply-To: <364821@nixpkgs.nixlore.dev>
References: <364821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364821/commits/2f8f771c7a071b5c573b63675634844093ac3f9b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dump1090/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/du/dump1090/package.nix b/pkgs/by-name/du/dump1090/package.nix
index ce4746f8ec75..9d23fe65006d 100644
--- a/pkgs/by-name/du/dump1090/package.nix
+++ b/pkgs/by-name/du/dump1090/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   hackrf,
   libbladeRF,
@@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-rc4mg+Px+0p2r38wxIah/rHqWjHSU0+KCPgqj/Gl3oo=";
   };
 
+  patches = [
+    # GCC 14 fix, remove when included in release
+    (fetchpatch {
+      url = "https://github.com/flightaware/dump1090/commit/eb08fd7fce8d133b0e7a0d45d0cb9423b09ddc55.patch";
+      hash = "sha256-le9rDeU4+r2kROjCuqt0cSN4pPkwfiD4YTdM9qFeYyQ=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
