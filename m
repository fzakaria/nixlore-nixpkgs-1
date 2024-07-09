From: "HurricanePootis" <hurricanepootis@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powerdevil: build with ddcutil support
Date: Tue, 09 Jul 2024 23:16:30 +0000
Message-ID: <325966.patch.daac18599743@nixpkgs.nixlore.dev>
In-Reply-To: <325966@nixpkgs.nixlore.dev>
References: <325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325966/commits/daac1859974388b4f6527bd76f2bd009db2b30fa
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/powerdevil/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/powerdevil/default.nix b/pkgs/kde/plasma/powerdevil/default.nix
index 8b0c270e85c6..64f58560f402 100644
--- a/pkgs/kde/plasma/powerdevil/default.nix
+++ b/pkgs/kde/plasma/powerdevil/default.nix
@@ -2,10 +2,11 @@
   mkKdeDerivation,
   pkg-config,
   libcap,
+  ddcutil,
 }:
 mkKdeDerivation {
   pname = "powerdevil";
 
   extraNativeBuildInputs = [pkg-config];
-  extraBuildInputs = [libcap];
+  extraBuildInputs = [libcap ddcutil];
 }
