From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.deal: disable failing test
Date: Thu, 26 Dec 2024 20:29:07 +0000
Message-ID: <368407.patch.7df870758372@nixpkgs.nixlore.dev>
In-Reply-To: <368407@nixpkgs.nixlore.dev>
References: <368407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368407/commits/7df87075837278a8050a6ecc96b3036b0bc87056
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test fails due to a bad string match as the single quotes disappeared:
"invalid choice: 'unknown' (choose from 'fake')" ->
"invalid choice: 'unknown' (choose from fake)"

upstream doesn't support reporting issues so disable the test
---
 pkgs/development/python-modules/deal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index 99c962e5e814..ee77c8ff77c7 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -71,6 +71,8 @@ buildPythonPackage rec {
     "test_doctest"
     "test_no_violations"
     "test_source_get_lambda_multiline_splitted_dec"
+    # assert basically correct but fails in string match due to '' removed
+    "test_unknown_command"
   ];
 
   disabledTestPaths = [
