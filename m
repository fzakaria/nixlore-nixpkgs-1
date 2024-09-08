From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ignite: mark broken on darwin
Date: Sun, 08 Sep 2024 14:01:52 +0000
Message-ID: <340521.patch.ff0a5f4ef33f@nixpkgs.nixlore.dev>
In-Reply-To: <340521@nixpkgs.nixlore.dev>
References: <340521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340521/commits/ff0a5f4ef33f0f52ad3184472e3d2b8acfdee3fa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ignite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
index efa9a412a05d..8d6145d9ad84 100644
--- a/pkgs/development/python-modules/ignite/default.nix
+++ b/pkgs/development/python-modules/ignite/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -95,5 +96,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/pytorch/ignite/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.bcdarwin ];
+    # ModuleNotFoundError: No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+    broken = stdenv.isDarwin;
   };
 }
