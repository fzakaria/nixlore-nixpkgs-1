From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] ocamlPackages.cohttp-eio: init at 6.2.0
Date: Tue, 27 May 2025 20:10:13 +0000
Message-ID: <411517.patch.ec1e7ec67ff8@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/ec1e7ec67ff8f887f65b5773a94891e00f6cd20d
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/eio.nix | 46 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cohttp/eio.nix

diff --git a/pkgs/development/ocaml-modules/cohttp/eio.nix b/pkgs/development/ocaml-modules/cohttp/eio.nix
new file mode 100644
index 000000000000..1c4155993aff
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cohttp/eio.nix
@@ -0,0 +1,46 @@
+{
+  buildDunePackage,
+  cohttp,
+  eio,
+  fmt,
+  http,
+  logs,
+  ptime,
+  uri,
+  alcotest,
+  ca-certs,
+  eio_main,
+  tls-eio,
+}:
+
+buildDunePackage {
+  pname = "cohttp-eio";
+  inherit (cohttp)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "5.1";
+
+  propagatedBuildInputs = [
+    cohttp
+    eio
+    fmt
+    http
+    logs
+    ptime
+    uri
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    ca-certs
+    eio_main
+    tls-eio
+  ];
+
+  meta = cohttp.meta // {
+    description = "CoHTTP implementation with eio backend";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 30d1068f2b0a..8faf3cb3eda6 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -261,6 +261,8 @@ let
 
         cohttp-async = callPackage ../development/ocaml-modules/cohttp/async.nix { };
 
+        cohttp-eio = callPackage ../development/ocaml-modules/cohttp/eio.nix { };
+
         cohttp-lwt = callPackage ../development/ocaml-modules/cohttp/lwt.nix { };
 
         cohttp-lwt-jsoo = callPackage ../development/ocaml-modules/cohttp/lwt-jsoo.nix { };
