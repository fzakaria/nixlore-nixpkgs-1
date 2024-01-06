From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runiq: fix build on darwin
Date: Sat, 06 Jan 2024 06:53:40 +0000
Message-ID: <279088.patch.946be2f92788@nixpkgs.nixlore.dev>
In-Reply-To: <279088@nixpkgs.nixlore.dev>
References: <279088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279088/commits/946be2f92788719f26cabacb976335b65a939df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/runiq/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/runiq/default.nix b/pkgs/tools/text/runiq/default.nix
index 4d2f34685f98..42b9e2aef395 100644
--- a/pkgs/tools/text/runiq/default.nix
+++ b/pkgs/tools/text/runiq/default.nix
@@ -1,4 +1,4 @@
-{ fetchCrate, lib, rustPlatform }:
+{ lib, rustPlatform, fetchCrate, stdenv, darwin }:
 
 rustPlatform.buildRustPackage rec {
   pname = "runiq";
@@ -11,6 +11,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WSMV0GNKNckN9uSPN647iDloGkNtaKcrZbeyglUappc=";
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
   meta = with lib; {
     description = "An efficient way to filter duplicate lines from input, à la uniq";
     homepage = "https://github.com/whitfin/runiq";
