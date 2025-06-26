From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.systembridgeconnector: fix tests on Darwin
Date: Thu, 26 Jun 2025 04:40:59 +0000
Message-ID: <420113.patch.5f2f28ec3ccd@nixpkgs.nixlore.dev>
In-Reply-To: <420113@nixpkgs.nixlore.dev>
References: <420113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420113/commits/5f2f28ec3ccdaed7d8a964735f5aa8ade95bf980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgeconnector/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index c60853410e42..8fd7fc89bb66 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -56,6 +56,8 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   disabledTests = [
     "test_get_data"
     "test_wait_for_response_timeout"
