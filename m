From: "Wulpey" <wulpine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jjui: add versionCheckHook
Date: Wed, 18 Jun 2025 08:28:36 +0000
Message-ID: <417773.patch.35601881adb5@nixpkgs.nixlore.dev>
In-Reply-To: <417773@nixpkgs.nixlore.dev>
References: <417773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417773/commits/35601881adb5d0b0fa948230ab3d9936d5332edc
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jjui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index b3e2b80a1315..4c963b3e3670 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "jjui";
@@ -19,6 +20,10 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
