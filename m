From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] buildRustPackage: fix passing depsExtraArgs to fetchCargoVendor
Date: Fri, 06 Dec 2024 02:25:35 +0000
Message-ID: <362288.patch.56125e272794@nixpkgs.nixlore.dev>
In-Reply-To: <362288@nixpkgs.nixlore.dev>
References: <362288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362288/commits/56125e272794454d81e21f593e4fd1ad3b2baf39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 455241a0366b4e8d7af7fc7612631a3021a8debe)
---
 pkgs/build-support/rust/build-rust-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 8fda358ee012..f5634cb80c14 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -71,7 +71,7 @@ let
     if cargoVendorDir != null then null
     else if cargoDeps != null then cargoDeps
     else if cargoLock != null then importCargoLock cargoLock
-    else if useFetchCargoVendor then (fetchCargoVendor {
+    else if useFetchCargoVendor then fetchCargoVendor ({
       inherit src srcs sourceRoot preUnpack unpackPhase postUnpack;
       name = cargoDepsName;
       patches = cargoPatches;
