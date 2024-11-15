From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-examples: fixup flakiness
Date: Fri, 15 Nov 2024 22:43:25 +0000
Message-ID: <356296.patch.f4a6547c3255@nixpkgs.nixlore.dev>
In-Reply-To: <356296@nixpkgs.nixlore.dev>
References: <356296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356296/commits/f4a6547c32555ff634174b9b96fbbc58bf56ca72
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-examples/default.nix            | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index fe4489dcf0ec..212e730c5cae 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -3,6 +3,7 @@
   black,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   hatchling,
   pytest,
   pytestCheckHook,
@@ -32,6 +33,13 @@ buildPythonPackage rec {
 
   pythonRemoveDeps = [ "ruff" ];
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/pydantic/pytest-examples/pull/37.patch";
+      hash = "sha256-SISZl2mTDrazQjlwtS9c/dkfY05VKapkdvCmfB0/cQU=";
+    })
+  ];
+
   build-system = [
     hatchling
   ];
