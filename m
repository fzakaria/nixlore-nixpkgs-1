From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Move package to pkgs/development/haskell-modules/non-hackage-packages.nix
Date: Sun, 10 Dec 2023 01:04:57 +0000
Message-ID: <273238.patch.679fca19c173@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/679fca19c173158cc28c4b1c53acb3b90c635a82
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat/package.nix      | 65 -------------------
 .../haskell-modules/non-hackage-packages.nix  |  1 +
 .../development/misc/haskell/simplex-chat.nix | 33 ++++++++++
 .../misc/haskell/simplex-chat/aeson.nix       | 42 ++++++++++++
 .../haskell/simplex-chat/direct-sqlcipher.nix | 20 ++++++
 .../misc/haskell/simplex-chat/hs-socks.nix    | 19 ++++++
 .../misc/haskell/simplex-chat/http2.nix       | 37 +++++++++++
 .../haskell/simplex-chat/simplex-chat.nix     | 53 +++++++++++++++
 .../misc/haskell/simplex-chat/simplexmq.nix   | 64 ++++++++++++++++++
 .../haskell/simplex-chat/sqlcipher-simple.nix | 26 ++++++++
 10 files changed, 295 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/si/simplex-chat/package.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/aeson.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/direct-sqlcipher.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/hs-socks.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/http2.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/simplex-chat.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/simplexmq.nix
 create mode 100644 pkgs/development/misc/haskell/simplex-chat/sqlcipher-simple.nix

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
deleted file mode 100644
index 5a84543f149b..000000000000
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib, haskell, fetchFromGitHub }:
-
-let
-  name = "simplex-chat";
-  compiler = "ghc96";
-  hlib = haskell.lib;
-
-  # helper to add git repo from simplex-chat org
-  simplexGit = name: rev: sha: fetchFromGitHub {
-    owner = "simplex-chat"; repo = name;
-    rev = rev;
-    sha256 = sha;
-  };
-
-  git_simplexmq = simplexGit "simplexmq"
-    "757b7eec81341d8560a326deab303bb6fb6a26a3"
-    "sha256-gDjuzkg8eDuXDeo8ebYHJ1oRzWsdM+sEQINs9P3tFk8=";
-  git_hs-socks = simplexGit "hs-socks"
-    "a30cc7a79a08d8108316094f8f2f82a0c5e1ac51"
-    "sha256-aEgouR5om+yElV5efcsLi+4plvq7qimrOTOkd7LdWnk=";
-  git_direct-sqlcipher = simplexGit "direct-sqlcipher"
-    "f814ee68b16a9447fbb467ccc8f29bdd3546bfd9"
-    "sha256-9/K1pnUnUTLj6OV5neQF6bDrQvtgi0a4VekJQuuGPE4=";
-  git_sqlcipher-simple = simplexGit "sqlcipher-simple"
-    "a46bd361a19376c5211f1058908fc0ae6bf42446"
-    "sha256-9JV2odagCkUWUGEe8dWmqHfjcBmn6rf6FAEBhxo6Gfw=";
-  git_aeson = simplexGit "aeson"
-    "aab7b5a14d6c5ea64c64dcaee418de1bb00dcc2b"
-    "sha256-OTuJENv5I+9bWy6crllDm1lhkncmye33SCiqh1Sb50s=";
-  git_http2 = fetchFromGitHub {
-    owner = "kazu-yamamoto";
-    repo = "http2";
-    rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
-    sha256 = "sha256-ZiG0vBtm8FZW1Lpe6zJnBMkzfq0iiEtjShXudwgA3Ts=";
-  };
-  git_simplex-chat = simplexGit "simplex-chat"
-    "eabe17a88ed0ac12a59445cbc0c688821013442d"
-    "sha256-yzLKMlpSSrxsVvLwud+vJRGCI29drpZ8QtvLqhfi9fY=";
-
-  haskellOverrides = self: super: {
-    direct-sqlcipher = self.callCabal2nix "direct-sqlcipher" git_direct-sqlcipher {};
-    sqlcipher-simple = hlib.dontCheck (self.callCabal2nix "sqlcipher-simple" git_sqlcipher-simple {});
-    simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callCabal2nix "simplexmq" git_simplexmq {}));
-    cryptostore = hlib.dontCheck super.cryptostore;
-    aeson = hlib.dontCheck (self.callCabal2nix "aeson" git_aeson {});
-    aeson-pretty = super.aeson-pretty_0_8_10;
-    vector = hlib.doJailbreak super.vector;
-    attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
-    http2 = self.callCabal2nix "http2" git_http2 {};
-    socks = self.callCabal2nix "socks" git_hs-socks {};
-    simplex-chat = self.callCabal2nix name git_simplex-chat {};
-  };
-
-  hp = haskell.packages."${compiler}".extend haskellOverrides;
-
-  meta = {
-    mainProgram = "simplex-chat";
-    homepage = "https://simplex.chat";
-    description = "Command line version of SimpleX Chat.";
-    license = lib.licenses.agpl3;
-    maintainers = [ lib.maintainers.eyeinsky ];
-    platforms = [ "x86_64-linux" ];
-  };
-
-in (hlib.dontCheck (hlib.doJailbreak hp.simplex-chat)) // { inherit meta; }
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index f78e333ae1d7..ff50ea8e212d 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -39,4 +39,5 @@ self: super: {
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
 
+  simplex-chat = self.callPackage ../misc/haskell/simplex-chat.nix {};
 }
diff --git a/pkgs/development/misc/haskell/simplex-chat.nix b/pkgs/development/misc/haskell/simplex-chat.nix
new file mode 100644
index 000000000000..b22d4bb6cc1c
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat.nix
@@ -0,0 +1,33 @@
+{ lib, haskell, fetchFromGitHub }:
+
+let
+  name = "simplex-chat";
+  compiler = "ghc96";
+  hlib = haskell.lib;
+
+  haskellOverrides = self: super: {
+    direct-sqlcipher = self.callPackage ./simplex-chat/direct-sqlcipher.nix {};
+    sqlcipher-simple = hlib.dontCheck (self.callPackage ./simplex-chat/sqlcipher-simple.nix {});
+    simplexmq = hlib.dontCheck (hlib.doJailbreak (self.callPackage ./simplex-chat/simplexmq.nix {}));
+    cryptostore = hlib.dontCheck super.cryptostore;
+    aeson = hlib.dontCheck (self.callPackage ./simplex-chat/aeson.nix {});
+    aeson-pretty = super.aeson-pretty_0_8_10;
+    vector = hlib.doJailbreak super.vector;
+    attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
+    http2 = self.callPackage ./simplex-chat/http2.nix {};
+    socks = self.callPackage ./simplex-chat/hs-socks.nix {};
+    simplex-chat = self.callPackage ./simplex-chat/simplex-chat.nix {};
+  };
+
+  hp = haskell.packages."${compiler}".extend haskellOverrides;
+
+  meta = {
+    mainProgram = "simplex-chat";
+    homepage = "https://simplex.chat";
+    description = "Command line version of SimpleX Chat.";
+    license = lib.licenses.agpl3;
+    maintainers = [ lib.maintainers.eyeinsky ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+in (hlib.dontCheck (hlib.doJailbreak hp.simplex-chat)) // { inherit meta; }
diff --git a/pkgs/development/misc/haskell/simplex-chat/aeson.nix b/pkgs/development/misc/haskell/simplex-chat/aeson.nix
new file mode 100644
index 000000000000..5d6e79777565
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/aeson.nix
@@ -0,0 +1,42 @@
+{ mkDerivation, base, base-compat, base-orphans, base16-bytestring
+, bytestring, containers, data-fix, deepseq, Diff, directory, dlist
+, exceptions, fetchgit, filepath, generic-deriving, generically
+, ghc-prim, hashable, indexed-traversable, integer-conversion
+, integer-logarithms, lib, network-uri, nothunks, OneTuple
+, primitive, QuickCheck, quickcheck-instances, scientific
+, semialign, strict, tagged, tasty, tasty-golden, tasty-hunit
+, tasty-quickcheck, template-haskell, text, text-iso8601
+, text-short, th-abstraction, these, time, time-compat
+, unordered-containers, uuid-types, vector, witherable
+}:
+mkDerivation {
+  pname = "aeson";
+  version = "2.2.1.0";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/aeson";
+    sha256 = "sha256-OTuJENv5I+9bWy6crllDm1lhkncmye33SCiqh1Sb50s=";
+    rev = "aab7b5a14d6c5ea64c64dcaee418de1bb00dcc2b";
+    fetchSubmodules = true;
+  };
+  libraryHaskellDepends = [
+    base bytestring containers data-fix deepseq dlist exceptions
+    generically ghc-prim hashable indexed-traversable
+    integer-conversion integer-logarithms network-uri OneTuple
+    primitive QuickCheck scientific semialign strict tagged
+    template-haskell text text-iso8601 text-short th-abstraction these
+    time time-compat unordered-containers uuid-types vector witherable
+  ];
+  testHaskellDepends = [
+    base base-compat base-orphans base16-bytestring bytestring
+    containers data-fix deepseq Diff directory dlist filepath
+    generic-deriving generically ghc-prim hashable indexed-traversable
+    integer-logarithms network-uri nothunks OneTuple primitive
+    QuickCheck quickcheck-instances scientific strict tagged tasty
+    tasty-golden tasty-hunit tasty-quickcheck template-haskell text
+    text-short these time time-compat unordered-containers uuid-types
+    vector
+  ];
+  homepage = "https://github.com/haskell/aeson";
+  description = "Fast JSON parsing and encoding";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/direct-sqlcipher.nix b/pkgs/development/misc/haskell/simplex-chat/direct-sqlcipher.nix
new file mode 100644
index 000000000000..d03e7019bcaf
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/direct-sqlcipher.nix
@@ -0,0 +1,20 @@
+{ mkDerivation, base, base16-bytestring, bytestring, directory
+, fetchgit, HUnit, lib, temporary, text
+}:
+mkDerivation {
+  pname = "direct-sqlcipher";
+  version = "2.3.28";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/direct-sqlcipher";
+    sha256 = "sha256-reCGBu1eVZU3h0gFduoHcQRBEH99Pm8PVmtyN4kbgeI=";
+    rev = "f814ee68b16a9447fbb467ccc8f29bdd3546bfd9";
+    fetchSubmodules = true;
+  };
+  libraryHaskellDepends = [ base bytestring text ];
+  testHaskellDepends = [
+    base base16-bytestring bytestring directory HUnit temporary text
+  ];
+  homepage = "https://github.com/simplex-chat/direct-sqlcipher";
+  description = "Low-level binding to SQLCipher. Includes UTF8 and BLOB support.";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/hs-socks.nix b/pkgs/development/misc/haskell/simplex-chat/hs-socks.nix
new file mode 100644
index 000000000000..e77714cdf425
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/hs-socks.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, base, basement, bytestring, cereal, fetchgit, lib
+, network
+}:
+mkDerivation {
+  pname = "socks";
+  version = "0.6.1";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/hs-socks";
+    sha256 = "sha256-aEgouR5om+yElV5efcsLi+4plvq7qimrOTOkd7LdWnk=";
+    rev = "a30cc7a79a08d8108316094f8f2f82a0c5e1ac51";
+    fetchSubmodules = true;
+  };
+  libraryHaskellDepends = [
+    base basement bytestring cereal network
+  ];
+  homepage = "http://github.com/vincenthz/hs-socks";
+  description = "Socks proxy (ver 5)";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/http2.nix b/pkgs/development/misc/haskell/simplex-chat/http2.nix
new file mode 100644
index 000000000000..f30346a140af
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/http2.nix
@@ -0,0 +1,37 @@
+{ mkDerivation, aeson, aeson-pretty, array, async, base
+, base16-bytestring, bytestring, case-insensitive, containers
+, crypton, directory, fetchgit, filepath, gauge, Glob, hspec
+, hspec-discover, http-types, lib, network, network-byte-order
+, network-control, network-run, random, stm, text, time-manager
+, typed-process, unix-time, unliftio, unordered-containers, vector
+}:
+mkDerivation {
+  pname = "http2";
+  version = "5.0.0";
+  src = fetchgit {
+    url = "https://github.com/kazu-yamamoto/http2";
+    sha256 = "sha256-ZiG0vBtm8FZW1Lpe6zJnBMkzfq0iiEtjShXudwgA3Ts=";
+    rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    array async base bytestring case-insensitive containers http-types
+    network network-byte-order network-control stm time-manager
+    unix-time unliftio
+  ];
+  testHaskellDepends = [
+    aeson aeson-pretty async base base16-bytestring bytestring crypton
+    directory filepath Glob hspec http-types network network-byte-order
+    network-run random text typed-process unordered-containers vector
+  ];
+  testToolDepends = [ hspec-discover ];
+  benchmarkHaskellDepends = [
+    array base bytestring case-insensitive containers gauge
+    network-byte-order stm
+  ];
+  homepage = "https://github.com/kazu-yamamoto/http2";
+  description = "HTTP/2 library";
+  license = lib.licenses.bsd3;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/simplex-chat.nix b/pkgs/development/misc/haskell/simplex-chat/simplex-chat.nix
new file mode 100644
index 000000000000..d6da14f6e9e4
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/simplex-chat.nix
@@ -0,0 +1,53 @@
+{ mkDerivation, aeson, ansi-terminal, async, attoparsec, base
+, base64-bytestring, bytestring, composition, constraints
+, containers, cryptonite, data-default, deepseq, direct-sqlcipher
+, directory, email-validate, exceptions, fetchgit, filepath
+, generic-random, hspec, http-types, http2, lib, memory, mtl
+, network, network-transport, optparse-applicative, process
+, QuickCheck, random, record-hasfield, silently, simple-logger
+, simplexmq, socks, sqlcipher-simple, stm, template-haskell
+, terminal, text, time, tls, unliftio, unliftio-core, websockets
+, zip
+}:
+mkDerivation {
+  pname = "simplex-chat";
+  version = "5.4.0.7";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/simplex-chat";
+    sha256 = "sha256-ukzCoAsQBTO5xjun07Ysd070s3QL608DDSubvNKI5Zw=";
+    rev = "2f7632a70f0d7904cb65f710bc6bc71edd44416e";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson ansi-terminal async attoparsec base base64-bytestring
+    bytestring composition constraints containers cryptonite
+    data-default direct-sqlcipher directory email-validate exceptions
+    filepath http-types http2 memory mtl network network-transport
+    optparse-applicative process random record-hasfield simple-logger
+    simplexmq socks sqlcipher-simple stm template-haskell terminal text
+    time tls unliftio unliftio-core zip
+  ];
+  executableHaskellDepends = [
+    aeson ansi-terminal async attoparsec base base64-bytestring
+    bytestring composition constraints containers cryptonite
+    data-default direct-sqlcipher directory email-validate exceptions
+    filepath http-types http2 memory mtl network network-transport
+    optparse-applicative process random record-hasfield simple-logger
+    simplexmq socks sqlcipher-simple stm template-haskell terminal text
+    time tls unliftio unliftio-core websockets zip
+  ];
+  testHaskellDepends = [
+    aeson ansi-terminal async attoparsec base base64-bytestring
+    bytestring composition constraints containers cryptonite
+    data-default deepseq direct-sqlcipher directory email-validate
+    exceptions filepath generic-random hspec http-types http2 memory
+    mtl network network-transport optparse-applicative process
+    QuickCheck random record-hasfield silently simple-logger simplexmq
+    socks sqlcipher-simple stm template-haskell terminal text time tls
+    unliftio unliftio-core zip
+  ];
+  homepage = "https://github.com/simplex-chat/simplex-chat#readme";
+  license = lib.licenses.agpl3Only;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/simplexmq.nix b/pkgs/development/misc/haskell/simplex-chat/simplexmq.nix
new file mode 100644
index 000000000000..35a710d0ffb9
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/simplexmq.nix
@@ -0,0 +1,64 @@
+{ mkDerivation, aeson, ansi-terminal, asn1-encoding, asn1-types
+, async, attoparsec, base, base64-bytestring, bytestring
+, case-insensitive, composition, constraints, containers
+, cryptonite, cryptostore, data-default, deepseq, direct-sqlcipher
+, directory, fetchgit, filepath, generic-random, hourglass, hspec
+, hspec-core, http-types, http2, HUnit, ini, iproute, iso8601-time
+, lib, main-tester, memory, mtl, network, network-info
+, network-transport, network-udp, openssl, optparse-applicative
+, process, QuickCheck, random, silently, simple-logger, socks
+, sqlcipher-simple, stm, template-haskell, temporary, text, time
+, time-compat, time-manager, timeit, tls, transformers, unliftio
+, unliftio-core, websockets, x509, x509-store, x509-validation
+, yaml
+}:
+mkDerivation {
+  pname = "simplexmq";
+  version = "5.4.0.7";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/simplexmq";
+    sha256 = "sha256-ITV4oJfgif9K8P+bLGlxdf0tu9F3X48a4hXe/wu0PJs=";
+    rev = "a860936072172e261480fa6bdd95203976e366b2";
+    fetchSubmodules = true;
+  };
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson ansi-terminal asn1-encoding asn1-types async attoparsec base
+    base64-bytestring bytestring case-insensitive composition
+    constraints containers cryptonite cryptostore data-default
+    direct-sqlcipher directory filepath hourglass http-types http2 ini
+    iproute iso8601-time memory mtl network network-info
+    network-transport network-udp optparse-applicative process random
+    simple-logger socks sqlcipher-simple stm template-haskell temporary
+    text time time-compat time-manager tls transformers unliftio
+    unliftio-core websockets x509 x509-store x509-validation yaml
+  ];
+  librarySystemDepends = [ openssl ];
+  executableHaskellDepends = [
+    aeson ansi-terminal asn1-encoding asn1-types async attoparsec base
+    base64-bytestring bytestring case-insensitive composition
+    constraints containers cryptonite cryptostore data-default
+    direct-sqlcipher directory filepath hourglass http-types http2 ini
+    iproute iso8601-time memory mtl network network-info
+    network-transport network-udp optparse-applicative process random
+    simple-logger socks sqlcipher-simple stm template-haskell temporary
+    text time time-compat time-manager tls transformers unliftio
+    unliftio-core websockets x509 x509-store x509-validation yaml
+  ];
+  testHaskellDepends = [
+    aeson ansi-terminal asn1-encoding asn1-types async attoparsec base
+    base64-bytestring bytestring case-insensitive composition
+    constraints containers cryptonite cryptostore data-default deepseq
+    direct-sqlcipher directory filepath generic-random hourglass hspec
+    hspec-core http-types http2 HUnit ini iproute iso8601-time
+    main-tester memory mtl network network-info network-transport
+    network-udp optparse-applicative process QuickCheck random silently
+    simple-logger socks sqlcipher-simple stm template-haskell temporary
+    text time time-compat time-manager timeit tls transformers unliftio
+    unliftio-core websockets x509 x509-store x509-validation yaml
+  ];
+  homepage = "https://github.com/simplex-chat/simplexmq#readme";
+  description = "SimpleXMQ message broker";
+  license = lib.licenses.agpl3Only;
+}
diff --git a/pkgs/development/misc/haskell/simplex-chat/sqlcipher-simple.nix b/pkgs/development/misc/haskell/simplex-chat/sqlcipher-simple.nix
new file mode 100644
index 000000000000..c4947352e1cb
--- /dev/null
+++ b/pkgs/development/misc/haskell/simplex-chat/sqlcipher-simple.nix
@@ -0,0 +1,26 @@
+{ mkDerivation, attoparsec, base, base16-bytestring, blaze-builder
+, blaze-textual, bytestring, containers, direct-sqlcipher
+, exceptions, fetchgit, HUnit, lib, Only, template-haskell, text
+, time, transformers
+}:
+mkDerivation {
+  pname = "sqlcipher-simple";
+  version = "0.4.18.1";
+  src = fetchgit {
+    url = "https://github.com/simplex-chat/sqlcipher-simple";
+    sha256 = "sha256-9JV2odagCkUWUGEe8dWmqHfjcBmn6rf6FAEBhxo6Gfw=";
+    rev = "a46bd361a19376c5211f1058908fc0ae6bf42446";
+    fetchSubmodules = true;
+  };
+  libraryHaskellDepends = [
+    attoparsec base blaze-builder blaze-textual bytestring containers
+    direct-sqlcipher exceptions Only template-haskell text time
+    transformers
+  ];
+  testHaskellDepends = [
+    base base16-bytestring bytestring direct-sqlcipher HUnit text time
+  ];
+  homepage = "https://github.com/simplex-chat/sqlcipher-simple";
+  description = "Mid-Level SQLite client library";
+  license = lib.licenses.bsd3;
+}
