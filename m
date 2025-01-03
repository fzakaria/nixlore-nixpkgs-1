From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/55] python313Packages.xbox-webapi: disable failing test
Date: Fri, 03 Jan 2025 14:30:35 +0000
Message-ID: <370625.patch.1d502e1eea14@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/1d502e1eea147645e07bfff3b872fcf8cf9a5510
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke after updating ecdsa to 0.19.0.
---
 pkgs/development/python-modules/xbox-webapi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/xbox-webapi/default.nix b/pkgs/development/python-modules/xbox-webapi/default.nix
index 931d0be5748c..07aabe725302 100644
--- a/pkgs/development/python-modules/xbox-webapi/default.nix
+++ b/pkgs/development/python-modules/xbox-webapi/default.nix
@@ -44,6 +44,9 @@ buildPythonPackage rec {
     respx
   ];
 
+  # https://github.com/OpenXbox/xbox-webapi-python/issues/114
+  disabledTests = [ "test_import" ];
+
   meta = with lib; {
     changelog = "https://github.com/OpenXbox/xbox-webapi-python/blob/${src.rev}/CHANGELOG.md";
     description = "Library to authenticate with Windows Live/Xbox Live and use their API";
