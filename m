From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/61] rPackages.ymd: fix build
Date: Thu, 17 Apr 2025 00:50:41 +0000
Message-ID: <399350.patch.d25cd773f7bc@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/d25cd773f7bc50b0a56aad7db0deee1cb692ceec
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 14895b28cd5a..bfc2f60164ad 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1742,6 +1742,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    ymd = old.ymd.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     SynExtend = old.SynExtend.overrideAttrs (attrs: {
       # build might fail due to race condition
       enableParallelBuilding = false;
