From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackags.redis: init at 0.8
Date: Mon, 07 Jul 2025 18:46:30 +0000
Message-ID: <423287.patch.e8687dc75039@nixpkgs.nixlore.dev>
In-Reply-To: <423287@nixpkgs.nixlore.dev>
References: <423287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423287/commits/e8687dc7503986e059e387edef92a50c75c3ee24
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/redis/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/redis/default.nix

diff --git a/pkgs/development/ocaml-modules/redis/default.nix b/pkgs/development/ocaml-modules/redis/default.nix
new file mode 100644
index 000000000000..e54e5b3e3cfb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/redis/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  re,
+  stdlib-shims,
+  uuidm,
+}:
+
+buildDunePackage rec {
+  pname = "redis";
+  version = "0.8";
+
+  minimalOCamlVersion = "4.03";
+
+  src = fetchurl {
+    url = "https://github.com/0xffea/ocaml-redis/releases/download/v${version}/redis-${version}.tbz";
+    hash = "sha256-Cli30Elur3tL/0bWK6PBBy229TK4jsQnN/0oVQux01I=";
+  };
+
+  propagatedBuildInputs = [
+    re
+    stdlib-shims
+    uuidm
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Redis client";
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/0xffea/ocaml-redis";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e9bee00dcd49..173cada7dd1d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1847,6 +1847,8 @@ let
 
         rebez = callPackage ../development/ocaml-modules/rebez { };
 
+        redis = callPackage ../development/ocaml-modules/redis/default.nix { };
+
         reperf = callPackage ../development/ocaml-modules/reperf { };
 
         repr = callPackage ../development/ocaml-modules/repr { };
