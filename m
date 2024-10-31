From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.keras: allow syncing ml-dtypes version with tensorflow
Date: Thu, 31 Oct 2024 18:40:00 +0000
Message-ID: <352687.patch.b4646372dc6e@nixpkgs.nixlore.dev>
In-Reply-To: <352687@nixpkgs.nixlore.dev>
References: <352687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352687/commits/b4646372dc6e124b2644dd80dc8a39046ee683b5
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 87f241d3b2ab..1c4a75be728e 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   dependencies = [
     absl-py
     h5py
-    ml-dtypes
+    ({ ml-dtypesTF = ml-dtypes; } // tensorflow).ml-dtypesTF
     namex
     numpy
     optree
