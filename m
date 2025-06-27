From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] removed ASL license declaration from lib/licenses.nix, added ASL license to meta.license in tensorpotential
Date: Fri, 27 Jun 2025 12:30:14 +0000
Message-ID: <420514.patch.7bbf25277565@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514/commits/7bbf25277565b04ce79526a075d8e427a24a707f
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                            | 5 -----
 pkgs/development/python-modules/tensorpotential/default.nix | 5 ++++-
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d1f5693c9871..7204e5e539c6 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -152,11 +152,6 @@ lib.mapAttrs mkLicense (
       fullName = "Artistic License 2.0";
     };
 
-    asl = {
-      fullName = "Academic Software License";
-      url = "https://github.com/ACEsuit/ACE.jl/blob/main/ASL.md";
-    };
-
     asl20 = {
       spdxId = "Apache-2.0";
       fullName = "Apache License 2.0";
diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
index b15b423ba0d8..a907cb08485c 100644
--- a/pkgs/development/python-modules/tensorpotential/default.nix
+++ b/pkgs/development/python-modules/tensorpotential/default.nix
@@ -35,7 +35,10 @@ buildPythonPackage rec {
     description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
     homepage = "https://github.com/ICAMS/grace-tensorpotential";
     changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
-    license = with lib.licenses; [ asl ];
+    license = {
+      fullName = "Academic Software License";
+      url = "https://github.com/ACEsuit/ACE.jl/blob/main/ASL.md";
+    };
     maintainers = with lib.maintainers; [ sh4k0 ];
   };
 }
