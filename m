From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] edb: add passthru.tests.version, use nix-update-script
Date: Fri, 20 Dec 2024 17:33:48 +0000
Message-ID: <366875.patch.a85be42abaa3@nixpkgs.nixlore.dev>
In-Reply-To: <366875@nixpkgs.nixlore.dev>
References: <366875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366875/commits/a85be42abaa384f36a306d6757ed8b067f821450
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/edb/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
index 1bdea24604dd..786209cb74f4 100644
--- a/pkgs/development/tools/misc/edb/default.nix
+++ b/pkgs/development/tools/misc/edb/default.nix
@@ -12,6 +12,8 @@
   qttools,
   qtbase,
   wrapQtAppsHook,
+  testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +55,14 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p src/qhexview/.git lib/gdtoa-desktop/.git
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "env QT_QPA_PLATFORM=minimal ${lib.getExe finalAttrs.finalPackage} --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Cross platform AArch32/x86/x86-64 debugger";
     mainProgram = "edb";
