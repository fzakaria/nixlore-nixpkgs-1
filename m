From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.guestfs: disable
Date: Thu, 27 Feb 2025 12:11:58 +0000
Message-ID: <385536.patch.08ca524e46da@nixpkgs.nixlore.dev>
In-Reply-To: <385536@nixpkgs.nixlore.dev>
References: <385536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385536/commits/08ca524e46da8188211b40183bf47d07ea2ab98f
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guestfs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
index 8c10cb697ef5..622742d79eb3 100644
--- a/pkgs/development/python-modules/guestfs/default.nix
+++ b/pkgs/development/python-modules/guestfs/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchurl,
   libguestfs,
+  pythonAtLeast,
   qemu,
 }:
 
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "1.40.1";
   format = "setuptools";
 
+  # undefined symbol: PyEval_CallObject
+  disabled = pythonAtLeast "3.13";
+
   src = fetchurl {
     url = "http://download.libguestfs.org/python/guestfs-${version}.tar.gz";
     sha256 = "06a4b5xf1rkhnzfvck91n0z9mlkrgy90s9na5a8da2g4p776lhkf";
