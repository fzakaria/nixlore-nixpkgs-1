From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.speechrecognition: drop obsolete httpx fix
Date: Wed, 02 Apr 2025 07:07:54 +0000
Message-ID: <395400.patch.821e2a4cf339@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400/commits/821e2a4cf339962466a5e4c073a322aaa08d704d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/speechrecognition/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index dda30d0a278b..9d7746fedf5e 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -79,11 +79,6 @@ buildPythonPackage rec {
     respx
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  preCheck = ''
-    # httpx since 0.28.0+ depends on SSL_CERT_FILE
-    SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-  '';
-
   pythonImportsCheck = [ "speech_recognition" ];
 
   disabledTests = [
