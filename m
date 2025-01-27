From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python313Packages.airtouch5py: relax bitarray constraint
Date: Mon, 27 Jan 2025 09:04:23 +0000
Message-ID: <377253.patch.ea23e68c428a@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/ea23e68c428a270b584bf6a512b78166d98a036b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airtouch5py/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index 56085fbac789..6a1b4a57c96a 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -30,7 +30,11 @@ buildPythonPackage rec {
   };
 
   build-system = [ poetry-core ];
-  pythonRelaxDeps = [ "crc" ];
+
+  pythonRelaxDeps = [
+    "bitarray"
+    "crc"
+  ];
 
   dependencies = [
     bitarray
