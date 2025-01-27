From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python312Packages.readme-renderer: fix build with pygment 2.19
Date: Mon, 27 Jan 2025 09:03:22 +0000
Message-ID: <377253.patch.fffe9f63263e@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/fffe9f63263e68e27dc5eda2b06998ef9bacedcd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readme-renderer/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index f2642aff1c2c..c51c4e74f521 100644
--- a/pkgs/development/python-modules/readme-renderer/default.nix
+++ b/pkgs/development/python-modules/readme-renderer/default.nix
@@ -4,6 +4,7 @@
   cmarkgfm,
   docutils,
   fetchPypi,
+  fetchpatch2,
   nh3,
   pygments,
   pytestCheckHook,
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-hxIDTqu/poBcrPFAK07rKnMCj3LRFm1vXLf5wEfF0eE=";
   };
 
+  patches = [
+    # https://github.com/pypa/readme_renderer/pull/325
+    (fetchpatch2 {
+      name = "pygment-2_19-compatibility.patch";
+      url = "https://github.com/pypa/readme_renderer/commit/04d5cfe76850192364eff344be7fe27730af8484.patch";
+      hash = "sha256-QBU3zL3DB8gYYwtKrIC8+H8798pU9Sz3T9e/Q/dXksw=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
