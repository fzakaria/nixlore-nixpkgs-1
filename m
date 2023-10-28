From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: optional proc-macro-srv-cli
Date: Sat, 28 Oct 2023 00:21:48 +0000
Message-ID: <263871.patch.044e6d684c91@nixpkgs.nixlore.dev>
In-Reply-To: <263871@nixpkgs.nixlore.dev>
References: <263871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263871/commits/044e6d684c91868db851aa3aaff2da689bcfc76d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/rust-analyzer/default.nix      | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index 9c2117111c74..e46d9bf7626e 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -7,6 +7,7 @@
 , cmake
 , libiconv
 , useMimalloc ? false
+, enableProcMacroSrvCli ? false
 , doCheck ? true
 , nix-update-script
 }:
@@ -23,8 +24,11 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-9ScvChrqG35GXwO6cFzZOgsq/5PdrUZDCTBRgkhoShk=";
   };
 
-  cargoBuildFlags = [ "--bin" "rust-analyzer" "--bin" "rust-analyzer-proc-macro-srv" ];
-  cargoTestFlags = [ "--package" "rust-analyzer" "--package" "proc-macro-srv-cli" ];
+  cargoBuildFlags = [ "--bin" "rust-analyzer" ]
+    ++ lib.optionals enableProcMacroSrvCli [ "--bin" "rust-analyzer-proc-macro-srv" ];
+  cargoTestFlags = [ "--package" "rust-analyzer" ]
+    ++ lib.optionals enableProcMacroSrvCli [ "--package" "proc-macro-srv-cli" ];
+  RUSTC_BOOTSTRAP = enableProcMacroSrvCli;
 
   # Code format check requires more dependencies but don't really matter for packaging.
   # So just ignore it.
@@ -37,7 +41,8 @@ rustPlatform.buildRustPackage rec {
     libiconv
   ];
 
-  buildFeatures = lib.optional useMimalloc "mimalloc";
+  buildFeatures = lib.optional useMimalloc "mimalloc"
+    ++ lib.optional enableProcMacroSrvCli "sysroot-abi";
 
   CFG_RELEASE = version;
 
@@ -47,11 +52,17 @@ rustPlatform.buildRustPackage rec {
   '';
 
   doInstallCheck = true;
-  installCheckPhase = ''
+  installCheckPhase = let
+    checkProcMacroSrvCli = ''
+      RUST_ANALYZER_INTERNALS_DO_NOT_USE='this is unstable' \
+        $out/bin/rust-analyzer-proc-macro-srv < /dev/null
+    '';
+  in ''
     runHook preInstallCheck
     versionOutput="$($out/bin/rust-analyzer --version)"
     echo "'rust-analyzer --version' returns: $versionOutput"
     [[ "$versionOutput" == "rust-analyzer ${version}" ]]
+    ${lib.optionalString enableProcMacroSrvCli checkProcMacroSrvCli}
     runHook postInstallCheck
   '';
 
