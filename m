From: "Justin Conner" <jstncnnr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: 24.11.0.85 -> 25.03.0.66
Date: Mon, 14 Apr 2025 17:50:31 +0000
Message-ID: <398631.patch.450ffeb54235@nixpkgs.nixlore.dev>
In-Reply-To: <398631@nixpkgs.nixlore.dev>
References: <398631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398631/commits/450ffeb542359bec46e17e1b9ed1db4064eaa041
X-GitHub-Login: jstncnnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix   |  2 ++
 .../networking/remote/citrix-workspace/sources.nix   | 12 +++++++++++-
 pkgs/top-level/all-packages.nix                      |  3 ++-
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index aa423f202c14..28724dbeb95f 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -45,6 +45,7 @@
   symlinkJoin,
   libpulseaudio,
   pcsclite,
+  sane-backends,
   glib-networking,
   llvmPackages,
   opencv4,
@@ -165,6 +166,7 @@ stdenv.mkDerivation rec {
     openssl'
     pango
     pcsclite
+    sane-backends
     speex
     (lib.getLib systemd)
     stdenv.cc.cc
diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index 801ba69d20f5..24559b1827ad 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -80,7 +80,7 @@ let
       x86hash = "";
       x64suffix = "98";
       x86suffix = "";
-      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest-2408.html";
     };
 
     "24.11.0" = {
@@ -94,6 +94,16 @@ let
       homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
     };
 
+    "25.03.0" = {
+      major = "25";
+      minor = "03";
+      patch = "0";
+      x64hash = "052zibykhig9091xl76z2x9vn4f74w5q8i9frlpc473pvfplsczk";
+      x86hash = "";
+      x64suffix = "66";
+      x86suffix = "";
+      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+    };
   };
 
   # Retain attribute-names for abandoned versions of Citrix workspace to
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69583de3f219..995951ce9b4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2908,8 +2908,9 @@ with pkgs;
     citrix_workspace_24_05_0
     citrix_workspace_24_08_0
     citrix_workspace_24_11_0
+    citrix_workspace_25_03_0
     ;
-  citrix_workspace = citrix_workspace_24_11_0;
+  citrix_workspace = citrix_workspace_25_03_0;
 
   cmst = libsForQt5.callPackage ../tools/networking/cmst { };
 
