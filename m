From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskell.packages.ghc94.hlint: use 3.6.1 to match ghc-lib 9.6.*
Date: Mon, 14 Apr 2025 20:45:58 +0000
Message-ID: <398668.patch.227a66b4b577@nixpkgs.nixlore.dev>
In-Reply-To: <398668@nixpkgs.nixlore.dev>
References: <398668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398668/commits/227a66b4b57793690d9976a9915853dcb49bc40e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.4.x.nix               |  2 +-
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 74 +++++++++++++++++++
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 83d8934728cf..d1354cb39f6e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -135,7 +135,7 @@ in
         haskell-language-server = allowInconsistentDependencies super.haskell-language-server;
         fourmolu = doJailbreak self.fourmolu_0_14_0_0; # ansi-terminal, Diff
         ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
-        hlint = super.hlint;
+        hlint = self.hlint_3_6_1;
         stylish-haskell = super.stylish-haskell;
       }
     )
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 46e48086ef4c..9301d4ea7e08 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -90,6 +90,7 @@ extra-packages:
   - hasql-pool < 1.1                    # 2025-01-19: Needed for building postgrest
   - hasql-transaction < 1.1.1           # 2025-01-19: Needed for building postgrest
   - hlint == 3.4.1                      # 2022-09-21: needed for hls with ghc-lib-parser 9.2
+  - hlint == 3.6.*                      # 2025-04-14: needed for hls with ghc-lib-parser 9.6
   - hnix-store-core < 0.7               # 2023-12-11: required by hnix-store-remote 0.6
   - hspec < 2.8                         # 2022-04-07: Needed for tasty-hspec 1.1.6
   - hspec-core < 2.8                    # 2022-04-07: Needed for tasty-hspec 1.1.6
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 39911128526e..81ed194a8278 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -330292,6 +330292,80 @@ self: {
     }
   ) { };
 
+  "hlint_3_6_1" = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      ansi-terminal,
+      base,
+      bytestring,
+      cmdargs,
+      containers,
+      cpphs,
+      data-default,
+      deriving-aeson,
+      directory,
+      extra,
+      file-embed,
+      filepath,
+      filepattern,
+      ghc-lib-parser,
+      ghc-lib-parser-ex,
+      hscolour,
+      process,
+      refact,
+      text,
+      transformers,
+      uniplate,
+      unordered-containers,
+      utf8-string,
+      vector,
+      yaml,
+    }:
+    mkDerivation {
+      pname = "hlint";
+      version = "3.6.1";
+      sha256 = "1za1cykiajyfl8ks59jdj6228qnlg5s96slc9jm9zcy1ncmi701j";
+      isLibrary = true;
+      isExecutable = true;
+      enableSeparateDataOutput = true;
+      libraryHaskellDepends = [
+        aeson
+        ansi-terminal
+        base
+        bytestring
+        cmdargs
+        containers
+        cpphs
+        data-default
+        deriving-aeson
+        directory
+        extra
+        file-embed
+        filepath
+        filepattern
+        ghc-lib-parser
+        ghc-lib-parser-ex
+        hscolour
+        process
+        refact
+        text
+        transformers
+        uniplate
+        unordered-containers
+        utf8-string
+        vector
+        yaml
+      ];
+      executableHaskellDepends = [ base ];
+      description = "Source code suggestions";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      mainProgram = "hlint";
+      maintainers = [ lib.maintainers.maralorn ];
+    }
+  ) { };
+
   "hlint" = callPackage (
     {
       mkDerivation,
