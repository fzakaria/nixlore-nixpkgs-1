From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] cbeams: replaced blessings with blessed
Date: Tue, 20 Aug 2024 20:17:54 +0000
Message-ID: <336152.patch.0305bd86005e@nixpkgs.nixlore.dev>
In-Reply-To: <336152@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152/commits/0305bd86005e18bbf68361e3b32f2ef914ebefaa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cbeams/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
index 928b03df09f7..2c473bdf3b03 100644
--- a/pkgs/misc/cbeams/default.nix
+++ b/pkgs/misc/cbeams/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonApplication, fetchPypi, isPy3k, blessings, docopt }:
+{ lib, buildPythonApplication, fetchPypi, isPy3k, blessed, docopt }:
 
 buildPythonApplication rec {
   pname = "cbeams";
@@ -10,7 +10,12 @@ buildPythonApplication rec {
     sha256 = "1agcjg6kmcyvk834xd2j60mi349qi9iw3dc2vwpd7pqwq1daq3gi";
   };
 
-  propagatedBuildInputs = [ blessings docopt ];
+  postPatch = ''
+    substituteInPlace cbeams/terminal.py \
+      --replace-fail "blessings" "blessed"
+  '';
+
+  propagatedBuildInputs = [ blessed docopt ];
 
   meta = with lib; {
     homepage = "https://github.com/tartley/cbeams";
