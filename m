From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redli: 0.14.0 -> 0.15.0
Date: Tue, 25 Feb 2025 02:15:33 +0000
Message-ID: <384931.patch.3c205236bd11@nixpkgs.nixlore.dev>
In-Reply-To: <384931@nixpkgs.nixlore.dev>
References: <384931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384931/commits/3c205236bd11692a75c59f03bc786df3f0405442
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redli/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/re/redli/package.nix b/pkgs/by-name/re/redli/package.nix
index 6a915ea5e73c..6f30315f1f41 100644
--- a/pkgs/by-name/re/redli/package.nix
+++ b/pkgs/by-name/re/redli/package.nix
@@ -1,27 +1,27 @@
 {
-  buildGoModule,
-  fetchFromGitHub,
   lib,
+  fetchFromGitHub,
+  buildGo124Module,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "redli";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "IBM-Cloud";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-BbhjelDY8z4ME2zzataMfDGyice0XZSb1r3wCLxspks=";
+    repo = "redli";
+    tag = "v${version}";
+    hash = "sha256-/D+kE45PN0rWYvBBm4oxjPWgS8kN/LNf76OTC5rBt1g=";
   };
 
-  vendorHash = "sha256-6zCkor/fQXKw2JxOKyVjsdsSI6BT7beAs4P0AlSXupE=";
+  vendorHash = "sha256-30a/cZNkXsR0+fv74mfFZnvsylqJDRU72t/cwJur1dU=";
 
-  meta = with lib; {
+  meta = {
     description = "Humane alternative to the Redis-cli and TLS";
     homepage = "https://github.com/IBM-Cloud/redli";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ tchekda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tchekda ];
     mainProgram = "redli";
   };
 }
