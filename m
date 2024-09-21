From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.protobuf4: pin to protobuf_25
Date: Sat, 21 Sep 2024 15:40:57 +0000
Message-ID: <343527.patch.f2a190aa6e09@nixpkgs.nixlore.dev>
In-Reply-To: <343527@nixpkgs.nixlore.dev>
References: <343527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343527/commits/f2a190aa6e09cfa4471aae8e82a50229d2cc60a4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25 is the last version that claims compatibility with protobuf4.
I've removed the comment, as it doesn't seem that later versions will
ever be supported.
---
 pkgs/development/python-modules/protobuf/4.nix | 2 --
 pkgs/top-level/python-packages.nix             | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf/4.nix b/pkgs/development/python-modules/protobuf/4.nix
index 9d10deca12a5..d58e21d195a1 100644
--- a/pkgs/development/python-modules/protobuf/4.nix
+++ b/pkgs/development/python-modules/protobuf/4.nix
@@ -124,8 +124,6 @@ buildPythonPackage {
     homepage = "https://developers.google.com/protocol-buffers/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ knedlsepp ];
-    # Tests are currently failing because backend is unavailable and causes tests to fail
-    # Progress tracked in https://github.com/NixOS/nixpkgs/pull/264902
     broken = lib.versionAtLeast protobuf.version "26";
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b42344a9532d..aad6f51dc202 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10605,7 +10605,7 @@ self: super: with self; {
 
   # Protobuf 4.x
   protobuf4 = callPackage ../development/python-modules/protobuf/4.nix {
-    protobuf = pkgs.protobuf;
+    protobuf = pkgs.protobuf_25;
   };
 
   # Protobuf 5.x
