From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] opentabletdriver: add version checking
Date: Fri, 20 Dec 2024 12:24:05 +0000
Message-ID: <366791.patch.a1e6b4711830@nixpkgs.nixlore.dev>
In-Reply-To: <366791@nixpkgs.nixlore.dev>
References: <366791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366791/commits/a1e6b47118309338f5e04917fcf800078adbcfb4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index 05dfbe770fe7..fcb0461de307 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -16,6 +16,7 @@
   nixosTests,
   udev,
   wrapGAppsHook3,
+  versionCheckHook,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -114,6 +115,12 @@ buildDotnetModule (finalAttrs: {
     })
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/otd-daemon";
+
   passthru = {
     updateScript = ./update.sh;
     tests = {
