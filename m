From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rang: 3.1.0 -> 3.2
Date: Sun, 23 Feb 2025 13:42:32 +0000
Message-ID: <384516.patch.ae31c5f2e825@nixpkgs.nixlore.dev>
In-Reply-To: <384516@nixpkgs.nixlore.dev>
References: <384516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384516/commits/ae31c5f2e82560ba734a9973c9216ac1228c8e61
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rang/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/rang/package.nix b/pkgs/by-name/ra/rang/package.nix
index 61b6fa19afe0..37d67d44d103 100644
--- a/pkgs/by-name/ra/rang/package.nix
+++ b/pkgs/by-name/ra/rang/package.nix
@@ -4,20 +4,24 @@
   fetchFromGitHub,
   cmake,
 }:
+
 stdenv.mkDerivation rec {
   pname = "rang";
-  version = "3.1.0";
+  version = "3.2";
+
   src = fetchFromGitHub {
     owner = "agauniyal";
     repo = "rang";
-    rev = "cabe04d6d6b05356fa8f9741704924788f0dd762";
-    sha256 = "0v2pz0l2smagr3j4abjccshg4agaccfz79m5ayvrvqq5d4rlds0s";
+    tag = "v${version}";
+    hash = "sha256-NK7jB5ijcu9OObmfLgiWxlJi4cVAhr7p6m9HKf+5TnQ=";
   };
+
   nativeBuildInputs = [ cmake ];
-  meta = with lib; {
-    description = "A Minimal, Header only Modern c++ library for terminal goodies";
+
+  meta = {
+    description = "Minimal, Header only Modern c++ library for terminal goodies";
     homepage = "https://agauniyal.github.io/rang/";
-    license = licenses.unlicense;
-    maintainers = [ maintainers.HaoZeke ];
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.HaoZeke ];
   };
 }
