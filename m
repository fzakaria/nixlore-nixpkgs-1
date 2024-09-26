From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: 0.5.6 -> 0.5.7
Date: Thu, 26 Sep 2024 23:01:32 +0000
Message-ID: <344754.patch.0a221ab2dedc@nixpkgs.nixlore.dev>
In-Reply-To: <344754@nixpkgs.nixlore.dev>
References: <344754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344754/commits/0a221ab2dedc11c89ed4e565b82155fe9cf0321b
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/dioxus-cli/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/rust/dioxus-cli/default.nix b/pkgs/development/tools/rust/dioxus-cli/default.nix
index b66b99b87bd3..148bb86601f6 100644
--- a/pkgs/development/tools/rust/dioxus-cli/default.nix
+++ b/pkgs/development/tools/rust/dioxus-cli/default.nix
@@ -7,20 +7,21 @@
 , cacert
 , openssl
 , darwin
+, nix-update-script
 , testers
 , dioxus-cli
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "dioxus-cli";
-  version = "0.5.6";
+  version = "0.5.7";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-cOd8OGkmebUYw6fNLO/kja81qKwqBuVpJqCix1Izf64=";
+    hash = "sha256-/LeMh5WX4dvkveu5w6qBQLbtoi5yUW6iad0YatA/tMQ=";
   };
 
-  cargoHash = "sha256-shllaNdg9g6fD8qRyCKpN47keFUTu0g96MzVX4BrhXI=";
+  cargoHash = "sha256-D6y2NiFqSf0u6icSKCRZK7ycR+GswOX627M7PEy/D6U=";
 
   nativeBuildInputs = [ pkg-config cacert ];
   buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -38,10 +39,9 @@ rustPlatform.buildRustPackage rec {
     "--skip=server::web::proxy::test::add_proxy_trailing_slash"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = dioxus-cli;
-    command = "${meta.mainProgram} --version";
-    inherit version;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = dioxus-cli; };
   };
 
   meta = with lib; {
