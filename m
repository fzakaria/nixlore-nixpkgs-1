From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: add Python project format
Date: Tue, 04 Jun 2024 07:19:22 +0000
Message-ID: <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
In-Reply-To: <317131@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131/commits/fe7db474291b6a1003eb7f26317e42f38df96723
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dxpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
index cc18cca0f8d8..40b7608018e9 100644
--- a/pkgs/development/python-modules/dxpy/default.nix
+++ b/pkgs/development/python-modules/dxpy/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
+  setuptools,
 
   # runtime dependencies
   certifi,
@@ -52,6 +53,9 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = [ xattr ];
 
+  pyproject = true;
+  build-system = [ setuptools ];
+
   # Tests require pandas 1.3.5, which requires too much compilation effort (in Nix).
   doCheck = false;
 
