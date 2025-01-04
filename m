From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addwater: 1.1.6 -> 1.2.2
Date: Sat, 04 Jan 2025 12:51:45 +0000
Message-ID: <370846.patch.164f941b1d82@nixpkgs.nixlore.dev>
In-Reply-To: <370846@nixpkgs.nixlore.dev>
References: <370846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370846/commits/164f941b1d8290bd3511c2ffe45ae60fec98d441
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addwater/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/addwater/package.nix b/pkgs/by-name/ad/addwater/package.nix
index 98c4c687fd24..d79cf096aebb 100644
--- a/pkgs/by-name/ad/addwater/package.nix
+++ b/pkgs/by-name/ad/addwater/package.nix
@@ -10,11 +10,12 @@
   python3Packages,
   wrapGAppsHook4,
   appstream,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "addwater";
-  version = "1.1.6";
+  version = "1.2.2";
   # built with meson, not a python format
   pyproject = false;
 
@@ -22,7 +23,7 @@ python3Packages.buildPythonApplication rec {
     owner = "largestgithubuseronearth";
     repo = "addwater";
     tag = "v${version}";
-    hash = "sha256-5iuSRA18TWj6naw5MraGZ1Y9OUWEVg2oKqQtkC8rMWw=";
+    hash = "sha256-BpV4nJbJNMI0Nzzsl1NbsWTNRMFRBSrUF1+Qdd7h6eg=";
   };
 
   buildInputs = [
@@ -45,6 +46,8 @@ python3Packages.buildPythonApplication rec {
     requests
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Installer for the fantastic GNOME for Firefox theme";
     homepage = "https://github.com/largestgithubuseronearth/addwater";
