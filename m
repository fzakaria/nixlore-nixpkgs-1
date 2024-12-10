From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tls-eio: init at 1.0.4
Date: Tue, 10 Dec 2024 22:01:39 +0000
Message-ID: <364047.patch.3035568c54e2@nixpkgs.nixlore.dev>
In-Reply-To: <364047@nixpkgs.nixlore.dev>
References: <364047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364047/commits/3035568c54e27440ce912dde917a7fc9eac1176e
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
