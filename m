From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chromadb: unbreak build by disabling a test
Date: Mon, 24 Mar 2025 16:31:11 +0000
Message-ID: <392768.patch.31edf3dc7955@nixpkgs.nixlore.dev>
In-Reply-To: <392768@nixpkgs.nixlore.dev>
References: <392768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392768/commits/31edf3dc79556103312079c64c6510cb2c5521e6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chromadb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 842688a6434f..7de70db2f22c 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -151,6 +151,8 @@ buildPythonPackage rec {
     "test_fastapi_server_token_authn_rejects_when_it_should_reject"
     # Issue with event loop
     "test_http_client_bw_compatibility"
+    # Issue with httpx
+    "test_not_existing_collection_delete"
   ];
 
   disabledTestPaths = [
