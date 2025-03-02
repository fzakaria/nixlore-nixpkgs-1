From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mockery: use go 1.24 for tests
Date: Sun, 02 Mar 2025 00:27:06 +0000
Message-ID: <386264.patch.df51ec004e37@nixpkgs.nixlore.dev>
In-Reply-To: <386264@nixpkgs.nixlore.dev>
References: <386264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386264/commits/df51ec004e377033a29aeb1f2f2a3dcb3673ba3a
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Go version shouldn't matter, but this keeps it consistent with the
version used for building.
---
 pkgs/by-name/go/go-mockery/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index e866ccdd7725..32e47e311b19 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildGo124Module, fetchFromGitHub, go-mockery, runCommand, go }:
+{ lib, buildGo124Module, fetchFromGitHub, go-mockery, runCommand, go_1_24 }:
 
 buildGo124Module rec {
   pname = "go-mockery";
@@ -31,7 +31,7 @@ buildGo124Module rec {
   passthru.tests = {
     generateMock = runCommand "${pname}-test" {
       nativeBuildInputs = [ go-mockery ];
-      buildInputs = [ go ];
+      buildInputs = [ go_1_24 ];
     } ''
       if [[ $(mockery --version) != *"${version}"* ]]; then
         echo "Error: program version does not match package version"
