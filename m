From: "Reza Rajan" <28660160+rezarajan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gpu-screen recorder: 5.5.1 -> 5.5.2 - update security wrapper to include cap_sys_nice which is added in 5.5.2
Date: Sun, 11 May 2025 13:12:59 +0000
Message-ID: <406168.patch.c958cc2fe979@nixpkgs.nixlore.dev>
In-Reply-To: <406168@nixpkgs.nixlore.dev>
References: <406168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406168/commits/c958cc2fe979619f258d19f915eb3ecf1060fe8b
X-GitHub-Login: rezarajan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix  | 6 ++++++
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 5a9401943dfe..156123de7a38 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -34,6 +34,12 @@ in
       capabilities = "cap_sys_admin+ep";
       source = "${package}/bin/gsr-kms-server";
     };
+    security.wrappers."gpu-screen-recorder" = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_sys_nice+ep";
+      source = "${package}/bin/gpu-screen-recorder";
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ timschumi ];
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 36cb3f697f1b..9877cc306920 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -28,12 +28,12 @@
 
 stdenv.mkDerivation rec {
   pname = "gpu-screen-recorder";
-  version = "5.5.1";
+  version = "5.5.2";
 
   src = fetchgit {
     url = "https://repo.dec05eba.com/${pname}";
     tag = version;
-    hash = "sha256-Fla5ETkflPM4piYJpy1h3/k3Wfgx/sZ25OSpk2bw8jU=";
+    hash = "sha256-F/lHPRtAnGDYHwDRpqHtwBJgRejw6xkYwCkC+jIgomQ=";
   };
 
   nativeBuildInputs = [
