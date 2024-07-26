From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ruff-api: add libiconv on Darwin
Date: Fri, 26 Jul 2024 21:35:48 +0000
Message-ID: <330274.patch.1f550850bb36@nixpkgs.nixlore.dev>
In-Reply-To: <330274@nixpkgs.nixlore.dev>
References: <330274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330274/commits/1f550850bb36afbce67c3069642033cc5740926d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruff-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ruff-api/default.nix b/pkgs/development/python-modules/ruff-api/default.nix
index 43170c431214..296006018edb 100644
--- a/pkgs/development/python-modules/ruff-api/default.nix
+++ b/pkgs/development/python-modules/ruff-api/default.nix
@@ -5,6 +5,7 @@
   cargo,
   darwin,
   fetchFromGitHub,
+  libiconv,
   pythonOlder,
   rustc,
   rustPlatform,
@@ -43,6 +44,7 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreFoundation
     darwin.apple_sdk.frameworks.CoreServices
+    libiconv
   ];
 
   # Tests have issues at the moment, check with next update
