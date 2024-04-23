From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/71] ueberzugpp: mark as broken when cudaSupport is enabled
Date: Tue, 23 Apr 2024 03:55:02 +0000
Message-ID: <306172.patch.54891904ab25@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/54891904ab25bdb8f50e83cbe08db6b6c32ff6aa
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/ueberzugpp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ue/ueberzugpp/package.nix b/pkgs/by-name/ue/ueberzugpp/package.nix
index 78c1f817ad6a..55f4c31fe078 100644
--- a/pkgs/by-name/ue/ueberzugpp/package.nix
+++ b/pkgs/by-name/ue/ueberzugpp/package.nix
@@ -1,4 +1,5 @@
-{ lib
+{ config
+, lib
 , stdenv
 , fetchFromGitHub
 , cmake
@@ -94,6 +95,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jstkdng/ueberzugpp";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ aleksana wegank ];
+    # Project fails to build with cudaSupport enabled due to oddity in OpenCV's cmake config file.
+    # Complains about missing FindCUDA.cmake file, which has been deprecated in CMake in favor of first-class language
+    # support for CUDA.
+    broken = config.cudaSupport;
     platforms = platforms.unix;
   };
 }
