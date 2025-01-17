From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipewire: set meta.pkgConfigModules
Date: Fri, 17 Jan 2025 18:27:21 +0000
Message-ID: <374603.patch.f11dba6313b6@nixpkgs.nixlore.dev>
In-Reply-To: <374603@nixpkgs.nixlore.dev>
References: <374603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374603/commits/f11dba6313b6dc378db580088c98c3efd179fdba
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 44cf13bddebe..d8f0d7f4d8de 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  testers,
   fetchFromGitLab,
   python3,
   meson,
@@ -220,7 +221,12 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "bin/pw-jack" "$jack"
   '';
 
-  passthru.tests.installed-tests = nixosTests.installed-tests.pipewire;
+  passthru.tests = {
+    installed-tests = nixosTests.installed-tests.pipewire;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = with lib; {
     description = "Server and user space API to deal with multimedia pipelines";
@@ -232,5 +238,9 @@ stdenv.mkDerivation (finalAttrs: {
       kranzes
       k900
     ];
+    pkgConfigModules = [
+      "libpipewire-0.3"
+      "libspa-0.2"
+    ];
   };
 })
