From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxmoxer: fix failing tests
Date: Fri, 09 May 2025 18:20:23 +0000
Message-ID: <405671.patch.ddd9e7e8c538@nixpkgs.nixlore.dev>
In-Reply-To: <405671@nixpkgs.nixlore.dev>
References: <405671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405671/commits/ddd9e7e8c538e8ec2088cd68ac56747edda3a1f3
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proxmoxer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index 957d3ce1aab3..5ef1b6dc00f5 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "proxmoxer";
-  version = "2.2.0";
+  version = "develop";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "proxmoxer";
     repo = "proxmoxer";
-    tag = version;
-    hash = "sha256-56PccWOZiYLPSaJrFfOqP9kTuHqqhgiF1DpnNgFSabI=";
+    rev = "cf1bcde696537c74ef00d8e71fb86735fb4c2c79";
+    hash = "sha256-h5Sla7/4XiZSGwKstyiqs/T2Qgi13jI9YMVPqDcF3sA=";
   };
 
   build-system = [ setuptools ];
