From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.chess: switch to pypa builder
Date: Sat, 05 Oct 2024 03:50:11 +0000
Message-ID: <346580.patch.81de557e0798@nixpkgs.nixlore.dev>
In-Reply-To: <346580@nixpkgs.nixlore.dev>
References: <346580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346580/commits/81de557e0798c693a975965770ce2844f7483b21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chess/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/chess/default.nix b/pkgs/development/python-modules/chess/default.nix
index f76a17eebec2..0162097baa15 100644
--- a/pkgs/development/python-modules/chess/default.nix
+++ b/pkgs/development/python-modules/chess/default.nix
@@ -3,13 +3,14 @@
   buildPythonPackage,
   fetchFromGitHub,
   python,
+  setuptools,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "chess";
   version = "1.11.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-+YNEm1QppXeeIjOKfCSQoQmuSzBsW4ws0ej/whjTAPg=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "chess" ];
 
   checkPhase = ''
