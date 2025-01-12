From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rclone: add versionCheckHook
Date: Sun, 12 Jan 2025 17:34:55 +0000
Message-ID: <373245.patch.3f79093ce0b4@nixpkgs.nixlore.dev>
In-Reply-To: <373245@nixpkgs.nixlore.dev>
References: <373245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373245/commits/3f79093ce0b442284cd0b7e45e2519033bd40af0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rclone/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index e821d7d3b1ff..f5acde79e2a5 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   buildPackages,
   installShellFiles,
+  versionCheckHook,
   makeWrapper,
   enableCmount ? true,
   fuse,
@@ -83,6 +84,13 @@ buildGoModule rec {
             --suffix PATH : "${lib.makeBinPath [ fuse3 ]}"
         '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "version" ];
+
   passthru.tests = {
     inherit librclone;
   };
