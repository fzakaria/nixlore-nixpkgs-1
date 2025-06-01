From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gencfsm: fix build error
Date: Sun, 01 Jun 2025 09:45:16 +0000
Message-ID: <412890.patch.6754de1be48f@nixpkgs.nixlore.dev>
In-Reply-To: <412890@nixpkgs.nixlore.dev>
References: <412890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412890/commits/6754de1be48f75c9e30865d733c8796e015ca89e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41916d90e65cee03176ddc5c7bc0f0ddffbd2159)
---
 pkgs/by-name/ge/gencfsm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ge/gencfsm/package.nix b/pkgs/by-name/ge/gencfsm/package.nix
index b1c2ae57305c..45342fcbe823 100644
--- a/pkgs/by-name/ge/gencfsm/package.nix
+++ b/pkgs/by-name/ge/gencfsm/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation rec {
     sha256 = "RXVwg/xhfAQv3pWp3UylOhMKDh9ZACTuKM4lPrn1dk8=";
   };
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # tools.c:38:5: error: implicit declaration of function 'gnome_encfs_manager_on_logout' []
+    "-Wno-implicit-function-declaration"
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
