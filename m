From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.lineax: 0.0.7 -> 0.0.8
Date: Fri, 28 Mar 2025 21:14:52 +0000
Message-ID: <394109.patch.518017034c0d@nixpkgs.nixlore.dev>
In-Reply-To: <394109@nixpkgs.nixlore.dev>
References: <394109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394109/commits/518017034c0dddd679c870753fae9da5246c764b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/lineax/compare/refs/tags/v0.0.7...v0.0.8

Changelog: https://github.com/patrick-kidger/lineax/releases/tag/v0.0.8
---
 .../python-modules/lineax/default.nix            | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/lineax/default.nix b/pkgs/development/python-modules/lineax/default.nix
index 8f6a41af46d8..3f31208364de 100644
--- a/pkgs/development/python-modules/lineax/default.nix
+++ b/pkgs/development/python-modules/lineax/default.nix
@@ -16,32 +16,20 @@
   beartype,
   pytest,
   python,
-
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
   pname = "lineax";
-  version = "0.0.7";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "lineax";
     tag = "v${version}";
-    hash = "sha256-HcFI55Ww/y7ZaUkawj7xWSb7VDTBec3u0ulWL8kTm2c=";
+    hash = "sha256-VMTDCExgxfCcd/3UZAglfAxAFaSjzFJJuvSWJAx2tJs=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Reported upstream: https://github.com/patrick-kidger/lineax/issues/118
-      # Fixed by https://github.com/patrick-kidger/lineax/pull/119
-      name = "fix-vmap-tests";
-      url = "https://github.com/patrick-kidger/lineax/pull/119/commits/d21552ac4c504d7b139ad8e4f15d5f102b54d705.patch";
-      hash = "sha256-pBejiqIVNjXi7dXuDBQdAy892wro1WxzwbI7v07N86c=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
