From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcachegrind: fix graphviz missing at runtime
Date: Sat, 22 Jun 2024 12:40:53 +0000
Message-ID: <321756.patch.53e7fbe0ec1d@nixpkgs.nixlore.dev>
In-Reply-To: <321756@nixpkgs.nixlore.dev>
References: <321756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321756/commits/53e7fbe0ec1da49366f69ec92f84a4491ea8746f
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kcachegrind/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/kcachegrind/default.nix b/pkgs/kde/gear/kcachegrind/default.nix
index 9023492d1740..52de8a88e666 100644
--- a/pkgs/kde/gear/kcachegrind/default.nix
+++ b/pkgs/kde/gear/kcachegrind/default.nix
@@ -1,9 +1,15 @@
 {
+  lib,
   mkKdeDerivation,
   qttools,
+  graphviz,
 }:
 mkKdeDerivation {
   pname = "kcachegrind";
 
   extraNativeBuildInputs = [qttools];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${lib.makeBinPath [ graphviz ]}"
+  ];
 }
