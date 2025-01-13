From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.json-stream: remove iconv
Date: Mon, 13 Jan 2025 09:24:16 +0000
Message-ID: <373396.patch.41258a55b64f@nixpkgs.nixlore.dev>
In-Reply-To: <373396@nixpkgs.nixlore.dev>
References: <373396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373396/commits/41258a55b64fb649242f1a7f9039c57f80176a9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-stream/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream/default.nix b/pkgs/development/python-modules/json-stream/default.nix
index a19e038af1ef..736f3278d1e5 100644
--- a/pkgs/development/python-modules/json-stream/default.nix
+++ b/pkgs/development/python-modules/json-stream/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchPypi,
   httpx,
-  iconv,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -27,8 +26,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];
-
   dependencies = [ json-stream-rs-tokenizer ];
 
   optional-dependencies = {
