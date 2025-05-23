From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.typedunits: init at 0-unstable-2505-05-09
Date: Fri, 23 May 2025 00:53:36 +0000
Message-ID: <409974.patch.b70410c93b35@nixpkgs.nixlore.dev>
In-Reply-To: <409974@nixpkgs.nixlore.dev>
References: <409974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409974/commits/b70410c93b35f15e0a5b43e3f02634d74c3d526c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44859d9bc791970803805ae8de3895e052c36217)
---
 pkgs/development/python-modules/typedunits/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                     | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
index c8ba6af13087..3f0ed6e1d4ac 100644
--- a/pkgs/development/python-modules/typedunits/default.nix
+++ b/pkgs/development/python-modules/typedunits/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage {
   disabledTestPaths = [
     # Flaky due to host timing differences under load
     "test_perf/test_array_with_dimension_performance.py"
-    "test_perf/test_value__array_performance.py"
+    "test_perf/test_value_array_performance.py"
     "test_perf/test_value_performance.py"
     "test_perf/test_value_with_dimension_performance.py"
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54ffc8fc113e..e78c2ec7366d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17883,6 +17883,8 @@ self: super: with self; {
 
   typed-settings = callPackage ../development/python-modules/typed-settings { };
 
+  typedunits = callPackage ../development/python-modules/typedunits { };
+
   typeguard = callPackage ../development/python-modules/typeguard { };
 
   typepy = callPackage ../development/python-modules/typepy { };
