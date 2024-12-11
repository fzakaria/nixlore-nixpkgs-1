From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tls-eio: init at 1.0.4
Date: Wed, 11 Dec 2024 10:24:29 +0000
Message-ID: <364191.patch.4f0595d55346@nixpkgs.nixlore.dev>
In-Reply-To: <364191@nixpkgs.nixlore.dev>
References: <364191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364191/commits/4f0595d55346fbf4a9746c7c2670893250424e4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37dc568acd913fb18235ba71bad8236648effe08)
---
 pkgs/development/ocaml-modules/tls/eio.nix | 36 ++++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix          |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tls/eio.nix

diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
new file mode 100644
index 000000000000..678893d4da29
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tls/eio.nix
@@ -0,0 +1,36 @@
+{
+  buildDunePackage,
+  crowbar,
+  eio,
+  eio_main,
+  logs,
+  mdx,
+  mirage-crypto-rng-eio,
+  ptime,
+  tls,
+}:
+
+buildDunePackage rec {
+  pname = "tls-eio";
+
+  inherit (tls) src meta version;
+
+  minimalOCamlVersion = "5.0";
+
+  doCheck = true;
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+  checkInputs = [
+    crowbar
+    eio_main
+    (mdx.override { inherit logs; })
+  ];
+
+  propagatedBuildInputs = [
+    ptime
+    eio
+    mirage-crypto-rng-eio
+    tls
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3431c113c2fb..618e94b92721 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1844,6 +1844,8 @@ let
 
     tls-async = callPackage ../development/ocaml-modules/tls/async.nix { };
 
+    tls-eio = callPackage ../development/ocaml-modules/tls/eio.nix { };
+
     tls-lwt = callPackage ../development/ocaml-modules/tls/lwt.nix { };
 
     tls-mirage = callPackage ../development/ocaml-modules/tls/mirage.nix { };
