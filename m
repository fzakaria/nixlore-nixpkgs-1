From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ahocorasick-rs: unbreak, add missing deps
Date: Fri, 08 Nov 2024 12:21:14 +0000
Message-ID: <354466.patch.1369cae5fe1a@nixpkgs.nixlore.dev>
In-Reply-To: <354466@nixpkgs.nixlore.dev>
References: <354466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354466/commits/1369cae5fe1a706530a515381a73223cf0a77932
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ahocorasick-rs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ahocorasick-rs/default.nix b/pkgs/development/python-modules/ahocorasick-rs/default.nix
index 63c849e3537b..2f81eb4ccc4d 100644
--- a/pkgs/development/python-modules/ahocorasick-rs/default.nix
+++ b/pkgs/development/python-modules/ahocorasick-rs/default.nix
@@ -1,11 +1,13 @@
 {
   lib,
   buildPythonPackage,
+  pythonOlder,
   fetchPypi,
   rustPlatform,
   pytestCheckHook,
   pyahocorasick,
   hypothesis,
+  typing-extensions,
   pytest-benchmark,
 }:
 
@@ -32,6 +34,8 @@ buildPythonPackage rec {
     cargoSetupHook
   ];
 
+  dependencies = lib.optionals (pythonOlder "3.12") [ typing-extensions ];
+
   nativeCheckInputs = [
     pytest-benchmark
     pytestCheckHook
