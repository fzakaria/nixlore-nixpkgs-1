From: "aqxa1" <github.unleveled546@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale-infcloud: fix radicale >=3.2 compatibility
Date: Mon, 03 Feb 2025 03:44:25 +0000
Message-ID: <379017.patch.0740efbb32e4@nixpkgs.nixlore.dev>
In-Reply-To: <379017@nixpkgs.nixlore.dev>
References: <379017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379017/commits/0740efbb32e4e9439e13ce9c1969be1f675c4e21
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/Unrud/RadicaleInfCloud/pull/27
---
 .../python-modules/radicale-infcloud/default.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/radicale-infcloud/default.nix b/pkgs/development/python-modules/radicale-infcloud/default.nix
index 073d5125859e..de2e4fd834e3 100644
--- a/pkgs/development/python-modules/radicale-infcloud/default.nix
+++ b/pkgs/development/python-modules/radicale-infcloud/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   radicale,
   setuptools,
@@ -18,6 +19,14 @@ buildPythonPackage {
     hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
   };
 
+  patches = [
+    # Radicale >=3.2 compatibility fix: https://github.com/Unrud/RadicaleInfCloud/pull/27
+    (fetchpatch {
+      url = "https://github.com/Unrud/RadicaleInfCloud/commit/c7487d34a544a499b751fdc92b01196edef599c6.patch";
+      sha256 = "sha256-H5cSKFYQhC7+zpdbi0ojU8UlRJnldXtxv6d8gJ8D39w=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ radicale ];
