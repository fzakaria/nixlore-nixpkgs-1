From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blosc2: mark broken on darwin platform
Date: Tue, 08 Jul 2025 22:40:37 +0000
Message-ID: <423645.patch.a4c0ecb106ad@nixpkgs.nixlore.dev>
In-Reply-To: <423645@nixpkgs.nixlore.dev>
References: <423645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423645/commits/a4c0ecb106ad85445b7ae5f54ab84107bfc36a78
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blosc2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index c615fd320fbb..63c643311f75 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   cmake,
@@ -82,5 +83,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/Blosc/python-blosc2/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ris ];
+    broken = stdenv.hostPlatform.isDarwin && pythonOlder "3.13";
   };
 }
