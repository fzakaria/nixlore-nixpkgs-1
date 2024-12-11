From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arion: 0.2.1.0 -> 0.2.2.0
Date: Wed, 11 Dec 2024 12:15:57 +0000
Message-ID: <364210.patch.c02b72d619a5@nixpkgs.nixlore.dev>
In-Reply-To: <364210@nixpkgs.nixlore.dev>
References: <364210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364210/commits/c02b72d619a518837e059581b454452bfdbb03ff
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hercules-ci/arion/releases/tag/v0.2.2.0
---
 .../replacements-by-name/arion-compose.nix    | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/arion-compose.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/arion-compose.nix b/pkgs/development/haskell-modules/replacements-by-name/arion-compose.nix
new file mode 100644
index 000000000000..3bbbf90b96ea
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/arion-compose.nix
@@ -0,0 +1,80 @@
+{
+  mkDerivation,
+  aeson,
+  aeson-pretty,
+  async,
+  base,
+  bytestring,
+  directory,
+  hspec,
+  lens,
+  lens-aeson,
+  lib,
+  optparse-applicative,
+  process,
+  protolude,
+  QuickCheck,
+  temporary,
+  text,
+  unix,
+}:
+mkDerivation {
+  pname = "arion-compose";
+  version = "0.2.2.0";
+  sha256 = "55c7484b90b278fe502bda5feff67dec37a9bd64454a68e6e855277d96d73d67";
+  isLibrary = true;
+  isExecutable = true;
+  enableSeparateDataOutput = true;
+  libraryHaskellDepends = [
+    aeson
+    aeson-pretty
+    async
+    base
+    bytestring
+    directory
+    lens
+    lens-aeson
+    process
+    protolude
+    temporary
+    text
+    unix
+  ];
+  executableHaskellDepends = [
+    aeson
+    aeson-pretty
+    async
+    base
+    bytestring
+    directory
+    lens
+    lens-aeson
+    optparse-applicative
+    process
+    protolude
+    temporary
+    text
+    unix
+  ];
+  testHaskellDepends = [
+    aeson
+    aeson-pretty
+    async
+    base
+    bytestring
+    directory
+    hspec
+    lens
+    lens-aeson
+    process
+    protolude
+    QuickCheck
+    temporary
+    text
+    unix
+  ];
+  homepage = "https://github.com/hercules-ci/arion#readme";
+  description = "Run docker-compose with help from Nix/NixOS";
+  license = lib.licenses.asl20;
+  mainProgram = "arion";
+}
