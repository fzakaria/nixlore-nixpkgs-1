From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python312Packages.s2clientprotocol: modernize
Date: Wed, 13 Nov 2024 00:59:58 +0000
Message-ID: <355563.patch.c275db4a2eae@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/c275db4a2eae7894232616e17e1bae944cec36ea
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s2clientprotocol/default.nix            | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
index 20a16053587a..1863f3c57585 100644
--- a/pkgs/development/python-modules/s2clientprotocol/default.nix
+++ b/pkgs/development/python-modules/s2clientprotocol/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchPypi,
   protobuf,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -17,10 +18,14 @@ buildPythonPackage rec {
 
   buildInputs = [ protobuf ];
 
+  pythonImportsCheck = [ "s2clientprotocol" ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "StarCraft II - client protocol";
     homepage = "https://github.com/Blizzard/s2client-proto";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pyrox0 ];
   };
 }
