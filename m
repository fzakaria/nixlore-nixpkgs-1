From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] added ASL to lib.licenses, modified default.nix with correct license
Date: Fri, 27 Jun 2025 12:30:13 +0000
Message-ID: <420514.patch.3bbae3a93d58@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514/commits/3bbae3a93d58bbac9965f935173c056fdab104c8
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                            | 5 +++++
 pkgs/development/python-modules/tensorpotential/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..d1f5693c9871 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -152,6 +152,11 @@ lib.mapAttrs mkLicense (
       fullName = "Artistic License 2.0";
     };
 
+    asl = {
+      fullName = "Academic Software License";
+      url = "https://github.com/ACEsuit/ACE.jl/blob/main/ASL.md";
+    };
+
     asl20 = {
       spdxId = "Apache-2.0";
       fullName = "Apache License 2.0";
diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
index b69e83d15b11..b15b423ba0d8 100644
--- a/pkgs/development/python-modules/tensorpotential/default.nix
+++ b/pkgs/development/python-modules/tensorpotential/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
     homepage = "https://github.com/ICAMS/grace-tensorpotential";
     changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
-    license = with lib.licenses; [ gpl2Only ];
+    license = with lib.licenses; [ asl ];
     maintainers = with lib.maintainers; [ sh4k0 ];
   };
 }
