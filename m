From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lixPackageSets.*.lix: omit unneeded Python packages when !doInstallCheck
Date: Sun, 13 Jul 2025 08:36:49 +0000
Message-ID: <424775.patch.098e2ec4ecd0@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775/commits/098e2ec4ecd08f1927a477d7d06aec7060434fd6
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/lix/common-lix.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 9c08270cc9db..18e5ed0cbe37 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -137,12 +137,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     # python3.withPackages does not splice properly, see https://github.com/NixOS/nixpkgs/issues/305858
-    (python3.pythonOnBuildForHost.withPackages (p: [
-      p.pytest
-      p.pytest-xdist
-      p.python-frontmatter
-      p.toml
-    ]))
+    (python3.pythonOnBuildForHost.withPackages (
+      p:
+      [
+        p.python-frontmatter
+        p.toml
+      ]
+      ++ lib.optionals finalAttrs.doInstallCheck [
+        p.pytest
+        p.pytest-xdist
+      ]
+    ))
     pkg-config
     flex
     jq
