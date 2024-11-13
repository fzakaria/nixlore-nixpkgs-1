From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.sigstore: add passthru.updateScript
Date: Wed, 13 Nov 2024 10:40:46 +0000
Message-ID: <355640.patch.1294537cb97c@nixpkgs.nixlore.dev>
In-Reply-To: <355640@nixpkgs.nixlore.dev>
References: <355640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355640/commits/1294537cb97c6ccedc62f6438b1e2098440e7abc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigstore/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 50afaabf6e98..52e6d927b82e 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -15,6 +15,7 @@
   pythonOlder,
   requests,
   rich,
+  nix-update-script,
   securesystemslib,
   sigstore-protobuf-specs,
   sigstore-rekor-types,
@@ -77,12 +78,14 @@ buildPythonPackage rec {
     "test_verifier"
   ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Codesigning tool for Python packages";
     homepage = "https://github.com/sigstore/sigstore-python";
     changelog = "https://github.com/sigstore/sigstore-python/blob/${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "sigstore";
   };
 }
