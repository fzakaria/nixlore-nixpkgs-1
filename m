From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] restate: 1.1.6 -> 1.2.0
Date: Sat, 15 Feb 2025 19:20:38 +0000
Message-ID: <382395.patch.d5cbaeb44834@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395/commits/d5cbaeb44834ea74da34e4879118f1cab50d00cf
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index efb80b0cf913..9f03c83bfe89 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -17,23 +17,23 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "restate";
-  version = "1.1.6";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${version}";
-    hash = "sha256-uDNPIL9Ox5rwWVzqWe74elHPGy6lSvWR1S7HsY6ATjc=";
+    hash = "sha256-omkugB/8V97QoUYBgag5LdqkqfNsM6P4Az9yWJjoRxw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-z7VAKU4bi6pX2z4jCKWDfQt8FFLN7ugnW2LOy6IHz/w=";
+  cargoHash = "sha256-zAN/8a+UTPxUpzSTgqK5WVgYjen5yn0/XSTiJtBZPj0=";
 
   env = {
     PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
 
-    VERGEN_GIT_COMMIT_DATE = "2024-12-23";
+    VERGEN_GIT_COMMIT_DATE = "2025-02-15";
     VERGEN_GIT_SHA = "v${version}";
 
     # rustflags as defined in the upstream's .cargo/config.toml
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage rec {
         targetFlags = rec {
           build = [
             "-C force-unwind-tables"
-            "-C debug-assertions"
             "--cfg uuid_unstable"
             "--cfg tokio_unstable"
           ];
