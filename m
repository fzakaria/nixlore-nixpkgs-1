From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.hercules-ci-cnix-api: 0.8.3.0 -> 0.8.4.0
Date: Wed, 12 Jun 2024 21:30:32 +0000
Message-ID: <319390.patch.b061bebc7b7e@nixpkgs.nixlore.dev>
In-Reply-To: <319390@nixpkgs.nixlore.dev>
References: <319390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319390/commits/b061bebc7b7e205dfbb85c4010b58713f94b9bb1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replacements-by-name/hercules-ci-api.nix  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/hercules-ci-api.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-api.nix b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-api.nix
new file mode 100644
index 000000000000..edd3ac13b10e
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-api.nix
@@ -0,0 +1,39 @@
+{ mkDerivation, aeson, base, bytestring, containers, cookie
+, exceptions, hashable, hercules-ci-api-core, hspec, http-api-data
+, http-media, insert-ordered-containers, lens, lens-aeson, lib
+, memory, network-uri, openapi3, profunctors, protolude, QuickCheck
+, quickcheck-classes, servant, servant-auth, servant-auth-swagger
+, servant-openapi3, servant-swagger, servant-swagger-ui-core
+, string-conv, swagger2, text, time, uuid, vector
+}:
+mkDerivation {
+  pname = "hercules-ci-api";
+  version = "0.8.4.0";
+  sha256 = "6e7701d374ba9c3fc0491985f67e1d4a1ac477cc1eff6e37e1dcdc00e29a45dc";
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson base bytestring containers cookie exceptions hashable
+    hercules-ci-api-core http-api-data http-media lens lens-aeson
+    memory network-uri openapi3 profunctors servant servant-auth
+    servant-auth-swagger servant-openapi3 servant-swagger
+    servant-swagger-ui-core string-conv swagger2 text time uuid
+  ];
+  executableHaskellDepends = [
+    aeson base bytestring containers cookie exceptions hashable
+    http-api-data http-media insert-ordered-containers lens memory
+    network-uri openapi3 profunctors servant servant-auth
+    servant-auth-swagger servant-openapi3 servant-swagger
+    servant-swagger-ui-core string-conv swagger2 text time uuid
+  ];
+  testHaskellDepends = [
+    aeson base bytestring containers exceptions hashable
+    hercules-ci-api-core hspec http-api-data http-media protolude
+    QuickCheck quickcheck-classes servant servant-auth string-conv text
+    time uuid vector
+  ];
+  homepage = "https://github.com/hercules-ci/hercules-ci-agent#readme";
+  description = "Hercules CI API definition with Servant";
+  license = lib.licenses.asl20;
+  mainProgram = "hercules-gen-swagger";
+}
