From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.eth-account: 0.13.4 -> 0.13.5
Date: Fri, 14 Feb 2025 14:30:02 +0000
Message-ID: <382069.patch.31f600f01400@nixpkgs.nixlore.dev>
In-Reply-To: <382069@nixpkgs.nixlore.dev>
References: <382069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382069/commits/31f600f01400298f6ca022de44f4968c6c785bf2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ethereum/eth-account/compare/refs/tags/v0.13.4...v0.13.5

Changelog: https://github.com/ethereum/eth-account/blob/v0.13.5/docs/release_notes.rst
---
 .../python-modules/eth-account/default.nix         | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 918100ec7f57..be26789c0623 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -2,7 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
   # dependencies
   bitarray,
   ckzg,
@@ -14,7 +17,8 @@
   hexbytes,
   rlp,
   websockets,
-  # nativeCheckInputs
+
+  # tests
   hypothesis,
   pydantic,
   pytestCheckHook,
@@ -23,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "eth-account";
-  version = "0.13.4";
+  version = "0.13.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-account";
     tag = "v${version}";
-    hash = "sha256-Y55WCgWJd2AaDNKbyBe9oi1soT19RdUjQWy5884Pcq8=";
+    hash = "sha256-CBD0vJLYA+3FreOTsVXJlDJhRvPbDUn4X55o6EF+uBA=";
   };
 
   build-system = [ setuptools ];
@@ -60,8 +64,12 @@ buildPythonPackage rec {
     "test_messages_where_all_3_sigs_match"
     "test_messages_where_eth_account_matches_ethers_but_not_metamask"
     "test_messages_where_eth_account_matches_metamask_but_not_ethers"
+
     # disable flaky fuzzing test
     "test_compatibility"
+
+    # Attempts at installing the wheel
+    "test_install_local_wheel"
   ];
 
   pythonImportsCheck = [ "eth_account" ];
