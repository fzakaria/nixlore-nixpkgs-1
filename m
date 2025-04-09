From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ocamlPackages.kafka: add indentation
Date: Wed, 09 Apr 2025 20:37:16 +0000
Message-ID: <397478.patch.f46ecca1db02@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/f46ecca1db025b72f5ca0b6a14356c719e7e4cfb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/kafka/default.nix           | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
index 595381ca2873..9c0698878a58 100644
--- a/pkgs/development/ocaml-modules/kafka/default.nix
+++ b/pkgs/development/ocaml-modules/kafka/default.nix
@@ -10,24 +10,25 @@
 lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
   "kafka is not available for OCaml ${ocaml.version}"
 
-buildDunePackage rec {
-  pname = "kafka";
-  version = "0.5";
+  buildDunePackage
+  rec {
+    pname = "kafka";
+    version = "0.5";
 
-  src = fetchurl {
-    url = "https://github.com/didier-wenzek/ocaml-kafka/releases/download/${version}/kafka-${version}.tbz";
-    sha256 = "0m9212yap0a00hd0f61i4y4fna3141p77qj3mm7jl1h4q60jdhvy";
-  };
+    src = fetchurl {
+      url = "https://github.com/didier-wenzek/ocaml-kafka/releases/download/${version}/kafka-${version}.tbz";
+      sha256 = "0m9212yap0a00hd0f61i4y4fna3141p77qj3mm7jl1h4q60jdhvy";
+    };
 
-  propagatedBuildInputs = [
-    rdkafka
-    zlib
-  ];
+    propagatedBuildInputs = [
+      rdkafka
+      zlib
+    ];
 
-  meta = with lib; {
-    homepage = "https://github.com/didier-wenzek/ocaml-kafka";
-    description = "OCaml bindings for Kafka";
-    license = licenses.mit;
-    maintainers = [ maintainers.vbgl ];
-  };
-}
+    meta = with lib; {
+      homepage = "https://github.com/didier-wenzek/ocaml-kafka";
+      description = "OCaml bindings for Kafka";
+      license = licenses.mit;
+      maintainers = [ maintainers.vbgl ];
+    };
+  }
