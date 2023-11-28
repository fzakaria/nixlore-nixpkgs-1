From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dnf5: add version test
Date: Tue, 28 Nov 2023 21:29:34 +0000
Message-ID: <270734.patch.0a8c0d45f772@nixpkgs.nixlore.dev>
In-Reply-To: <270734@nixpkgs.nixlore.dev>
References: <270734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270734/commits/0a8c0d45f772429c6fb8f2bc393480319f1c302e
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6dc8cbd7a3533d6346424a8c445ee8a5e987bf7f)
---
 pkgs/tools/package-management/dnf5/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/dnf5/default.nix b/pkgs/tools/package-management/dnf5/default.nix
index 6b4e9bd2b8ca..0476da3d5fbd 100644
--- a/pkgs/tools/package-management/dnf5/default.nix
+++ b/pkgs/tools/package-management/dnf5/default.nix
@@ -23,6 +23,7 @@
 , sphinx
 , sqlite
 , systemd
+, testers
 , toml11
 , zchunk
 }:
@@ -104,6 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontFixCmake = true;
 
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
   meta = with lib; {
     description = "Next-generation RPM package management system";
     homepage = "https://github.com/rpm-software-management/dnf5";
