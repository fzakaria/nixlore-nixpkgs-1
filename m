From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: add patch for CVE-2024-44070
Date: Sun, 08 Sep 2024 12:39:13 +0000
Message-ID: <340508.patch.f37f3c87f372@nixpkgs.nixlore.dev>
In-Reply-To: <340508@nixpkgs.nixlore.dev>
References: <340508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340508/commits/f37f3c87f372efade5dbbfddc6c6635b15bd8c9d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d2c529431c87bdb8b86bbe0a73d15b1150ca9d2)
---
 pkgs/servers/frr/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index ce2e349afdb2..d1f8272bd2f8 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -95,6 +95,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-bY5SSF/fmKQc8ECPik0v/ZlUiFsbZhwG2C5pbmoMzwQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-44070.patch";
+      url = "https://github.com/FRRouting/frr/commit/fea4ed5043b4a523921f970a39a565d2c1ca381f.patch";
+      hash = "sha256-X9FjQeOvo92+mL1z3u5W0LBhhePDAyhFAqh8sAtNNm8=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     bison
