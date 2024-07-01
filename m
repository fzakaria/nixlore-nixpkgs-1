From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons_4_5_2: pin to python311
Date: Mon, 01 Jul 2024 14:24:46 +0000
Message-ID: <323816.patch.f8e3629ee5fa@nixpkgs.nixlore.dev>
In-Reply-To: <323816@nixpkgs.nixlore.dev>
References: <323816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323816/commits/f8e3629ee5faa7bb40d8bb8572abb768b54524a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version still requires distutils.
---
 pkgs/development/tools/build-managers/scons/4.5.2.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/scons/4.5.2.nix b/pkgs/development/tools/build-managers/scons/4.5.2.nix
index 6b5720c86ee6..2d89d2451312 100644
--- a/pkgs/development/tools/build-managers/scons/4.5.2.nix
+++ b/pkgs/development/tools/build-managers/scons/4.5.2.nix
@@ -1,6 +1,8 @@
-{ lib, fetchFromGitHub, python3 }:
+{ lib, fetchFromGitHub, python311 }:
 
 let
+  python3 = python311;
+
   pname = "scons";
   version = "4.5.2";
   src = fetchFromGitHub {
