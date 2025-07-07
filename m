From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: move js runtimes and git to nativeCheckInputs
Date: Mon, 07 Jul 2025 13:23:50 +0000
Message-ID: <423202.patch.bea380e8341d@nixpkgs.nixlore.dev>
In-Reply-To: <423202@nixpkgs.nixlore.dev>
References: <423202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423202/commits/bea380e8341d66fed40ea5e4593c6283cd40cdff
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JS runtimes are only used during checks for the runtime
integration tests.
Added comment for inclusion of git.
---
 pkgs/by-name/gl/gleam/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 3a5c11c5d686..a5d62130972f 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -27,16 +27,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-TJqylGjXdkunE5mHkpFnvv3SENBFwtQehV0q2k3hNMY=";
 
   nativeBuildInputs = [
-    git
     pkg-config
     erlang_27
+  ];
+
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [
+    # used by several tests
+    git
+
+    # js runtimes used for integration tests
     nodejs
     bun
     deno
   ];
 
-  buildInputs = [ openssl ];
-
   checkFlags = [
     # Makes a network request
     "--skip=tests::echo::echo_dict"
