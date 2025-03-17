From: "icyrockcom" <icyrock.com@icyrock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: 24.8.0.98 -> 24.11.0.85
Date: Mon, 17 Mar 2025 00:27:06 +0000
Message-ID: <390538.patch.a7ca5e107c70@nixpkgs.nixlore.dev>
In-Reply-To: <390538@nixpkgs.nixlore.dev>
References: <390538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390538/commits/a7ca5e107c70c08cdf7976cc532e94b8d2a7dacb
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix   |  1 +
 .../networking/remote/citrix-workspace/sources.nix   | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  3 ++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index e7772624061e..e8e9867e2cdd 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation rec {
     opencv4'
     openssl'
     pango
+    pcsclite
     speex
     (lib.getLib systemd)
     stdenv.cc.cc
diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index 328d330475fd..801ba69d20f5 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -82,6 +82,18 @@ let
       x86suffix = "";
       homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
     };
+
+    "24.11.0" = {
+      major = "24";
+      minor = "11";
+      patch = "0";
+      x64hash = "0kylvqdzkw0635mbb6r5k1lamdjf1hr9pk5rxcff63z4f8q0g3zf";
+      x86hash = "";
+      x64suffix = "85";
+      x86suffix = "";
+      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+    };
+
   };
 
   # Retain attribute-names for abandoned versions of Citrix workspace to
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 414488dbf1e9..ffe9fdb31173 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2748,8 +2748,9 @@ with pkgs;
     citrix_workspace_24_02_0
     citrix_workspace_24_05_0
     citrix_workspace_24_08_0
+    citrix_workspace_24_11_0
   ;
-  citrix_workspace = citrix_workspace_24_08_0;
+  citrix_workspace = citrix_workspace_24_11_0;
 
   cmst = libsForQt5.callPackage ../tools/networking/cmst { };
 
