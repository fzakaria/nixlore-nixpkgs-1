From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-openwakeword: migrate to tensorflow-bin
Date: Sat, 16 Nov 2024 20:51:59 +0000
Message-ID: <356560.patch.f90cf46cb6f0@nixpkgs.nixlore.dev>
In-Reply-To: <356560@nixpkgs.nixlore.dev>
References: <356560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356560/commits/f90cf46cb6f0fb98c9abac1f083f664edd1fbcee
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Python 3.12 we don't have a working tensorflow source build, which
currently blocks usage of this package.
---
 pkgs/tools/audio/wyoming/openwakeword.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/wyoming/openwakeword.nix b/pkgs/tools/audio/wyoming/openwakeword.nix
index 78fb2e81d9fe..1610f45c2a7f 100644
--- a/pkgs/tools/audio/wyoming/openwakeword.nix
+++ b/pkgs/tools/audio/wyoming/openwakeword.nix
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
-    tensorflow
+    tensorflow-bin
     wyoming
   ];
 
