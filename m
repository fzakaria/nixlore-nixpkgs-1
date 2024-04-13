From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pcsclite: add passthru.tests.pkg-config, meta.pkgConfigModules
Date: Sat, 13 Apr 2024 10:27:29 +0000
Message-ID: <303809.patch.36ba93434879@nixpkgs.nixlore.dev>
In-Reply-To: <303809@nixpkgs.nixlore.dev>
References: <303809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303809/commits/36ba93434879027d3c482a77c0bcdea8d17d84cb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 956bf451c7bf..54f6a2099fe1 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -75,9 +75,12 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals polkitSupport [ dbus polkit ];
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "pcscd --version";
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "pcscd --version";
+      };
     };
     updateScript = nix-update-script { };
   };
@@ -89,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd3;
     mainProgram = "pcscd";
     maintainers = [ maintainers.anthonyroussel ];
+    pkgConfigModules = [ "libpcsclite" ];
     platforms = with platforms; unix;
   };
 })
