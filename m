From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pytorch-pfn-extras: add patch to avoid regression from CVE-2024-27318 fix
Date: Thu, 14 Mar 2024 20:18:48 +0000
Message-ID: <295967.patch.bed1cafc5707@nixpkgs.nixlore.dev>
In-Reply-To: <295967@nixpkgs.nixlore.dev>
References: <295967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295967/commits/bed1cafc5707bd51a3fc9872ecfc1f248276bc8e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-pfn-extras/default.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 56473cc95ae2..53c11560ed06 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -1,5 +1,6 @@
 { buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , lib
 , numpy
 , onnx
@@ -22,6 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-juoLw/qfq4YF7opyR7cTYCVzUa9pXVvQnvGntcQhBr4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "onnx-CVE-2024-27318-fix-compat.patch";
+      url = "https://github.com/pfnet/pytorch-pfn-extras/commit/730085cbbabcbd8209c93587d7dc3a54c51b5189.patch";
+      hash = "sha256-0ILOi6mLI62vW5C8qigYugR1Ikkt/3HngfPaBSgQk1g=";
+    })
+  ];
+
   propagatedBuildInputs = [ numpy packaging torch typing-extensions ];
 
   nativeCheckInputs = [ onnx pytestCheckHook torchvision ];
