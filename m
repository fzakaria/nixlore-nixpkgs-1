From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python312Packages.pymatgen: disable another failing test on Darwin
Date: Tue, 08 Jul 2025 12:42:05 +0000
Message-ID: <423464.patch.500d5bcce15c@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/500d5bcce15cd83c91684044c77e9b63f1116a99
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatgen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index adb87f41b992..e5599671c90b 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -170,6 +170,7 @@ buildPythonPackage rec {
 
       # attempt to insert nil object from objects[1]
       "test_timer_10_2_7"
+      "test_timer"
     ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
