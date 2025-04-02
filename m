From: "pongo1231" <pongo1999712@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] persistent-evdev: don't use python3Packages
Date: Wed, 02 Apr 2025 17:00:13 +0000
Message-ID: <395537.patch.8636485550a0@nixpkgs.nixlore.dev>
In-Reply-To: <395537@nixpkgs.nixlore.dev>
References: <395537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395537/commits/8636485550a0842097b67a95f0216068fe6a7f77
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/persistent-evdev/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/persistent-evdev/default.nix b/pkgs/servers/persistent-evdev/default.nix
index 36f125c913fa..088607dbb592 100644
--- a/pkgs/servers/persistent-evdev/default.nix
+++ b/pkgs/servers/persistent-evdev/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python3Packages,
+  evdev,
+  pyudev,
 }:
 
 buildPythonPackage rec {
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "d0i6DL/qgDELet4ew2lyVqzd9TApivRxL3zA3dcsQXY=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     evdev
     pyudev
   ];
