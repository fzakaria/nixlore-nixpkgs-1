From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rustPlatform.fetchCargoTarball: support pname, version
Date: Wed, 07 Aug 2024 11:02:45 +0000
Message-ID: <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
In-Reply-To: <332975@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975/commits/3207bc22374806a175923147df90175f1cc89496
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/fetch-cargo-tarball/default.nix      | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index a1fa2f074f84..c16f3540e6ae 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -26,7 +26,9 @@ let
   };
 in
 {
-  name ? "cargo-deps",
+  pname ? null,
+  version ? null,
+  name ? if args ? pname && args ? version then "${pname}-${version}" else "cargo-deps",
   src ? null,
   srcs ? [ ],
   patches ? [ ],
@@ -36,7 +38,23 @@ in
   ...
 }@args:
 
+assert lib.assertMsg (
+  (args ? pname || args ? version) -> !(args ? name)
+) "Either specify `pname` with `version`, or specify `name` only, not a mix of both.";
+assert lib.assertMsg (
+  args ? pname == args ? version
+) "If `pname` is specified, `version` must be also, and vice versa.";
 let
+  # args to remove from the final call to stdenv.mkDerivation, as we've already handled them
+  removedArgs = [
+    "name"
+    "pname"
+    "version"
+    "sha256"
+    "cargoUpdateHook"
+    "nativeBuildInputs"
+  ];
+
   hash_ =
     if args ? hash then
       {
@@ -134,10 +152,5 @@ stdenv.mkDerivation (
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_CRATES_INDEX" ];
   }
-  // (builtins.removeAttrs args [
-    "name"
-    "sha256"
-    "cargoUpdateHook"
-    "nativeBuildInputs"
-  ])
+  // (removeAttrs args removedArgs)
 )
