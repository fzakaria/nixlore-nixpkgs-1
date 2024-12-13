From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-netlogd: 1.4.2 -> 1.4.3
Date: Fri, 13 Dec 2024 02:44:06 +0000
Message-ID: <364776.patch.1d4734457d82@nixpkgs.nixlore.dev>
In-Reply-To: <364776@nixpkgs.nixlore.dev>
References: <364776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364776/commits/1d4734457d8248e2ce8856543152f5bea746661f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/systemd/systemd-netlogd/releases/tag/v1.4.3
Diff: https://github.com/systemd/systemd-netlogd/compare/v1.4.2...v1.4.3
(cherry picked from commit 9b5546a02f0129eb03a1447f28ef1a307a1e93ac)
---
 pkgs/by-name/sy/systemd-netlogd/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-netlogd/package.nix b/pkgs/by-name/sy/systemd-netlogd/package.nix
index 177994c04c53..8f5d5d18f890 100644
--- a/pkgs/by-name/sy/systemd-netlogd/package.nix
+++ b/pkgs/by-name/sy/systemd-netlogd/package.nix
@@ -18,13 +18,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "systemd-netlogd";
-  version = "1.4.2";
+  version = "1.4.3";
+
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd-netlogd";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-FwBwhsnVathlRQjKyrsPpZZlCb2rIpVuHGq9mG3mNsw=";
+    hash = "sha256-NwDmNrq2rLing5BQrSXoNDErcLK0Q8go9TN9zLSW5rE=";
   };
 
   # Fixup a few installation paths
@@ -40,11 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '@PKGPREFIX@/systemd-netlogd' '${placeholder "out"}/bin/systemd-netlogd'
   '';
 
-  outputs = [
-    "out"
-    "man"
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = lib.optionalAttrs (stdenv.buildPlatform.system == "x86_64-linux") {
       aarch64-cross = pkgsCross.aarch64-multiplatform.systemd-netlogd;
     };
+
     updateScript = nix-update-script { };
   };
 
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/systemd/systemd-netlogd/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ getchoo ];
-    inherit (systemd.meta) platforms;
     mainProgram = "systemd-netlogd";
+    inherit (systemd.meta) platforms;
   };
 })
