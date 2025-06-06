From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocamlPackages.dream: fix build failure by updating mirage-crypto
Date: Fri, 06 Jun 2025 15:08:22 +0000
Message-ID: <414541.patch.33de02f17595@nixpkgs.nixlore.dev>
In-Reply-To: <414541@nixpkgs.nixlore.dev>
References: <414541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414541/commits/33de02f1759500ba2240c09f44423242804aad8a
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dream/default.nix           | 28 +++++++++++++++++--
 .../ocaml-modules/dream/httpaf.nix            |  1 -
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
index d35993507938..f7ca3b73e406 100644
--- a/pkgs/development/ocaml-modules/dream/default.nix
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildDunePackage,
   dream-pure,
   lwt_ppx,
@@ -18,14 +17,39 @@
   markup,
   mirage-clock,
   mirage-crypto-rng,
-  mirage-crypto-rng-lwt,
   multipart_form-lwt,
   ssl,
   unstrctrd,
   uri,
   yojson,
+  # for mirage-crypro-rng-lwt 1.2.0
+  # It is removed from mirage-crypto 2.1.0 now.
+  fetchurl,
+  duration,
+  logs,
+  mtime,
+  lwt,
 }:
 
+let
+  mirage-crypto-rng-lwt = buildDunePackage rec {
+    pname = "mirage-crypto-rng-lwt";
+    version = "1.2.0";
+    src = fetchurl {
+      url = "https://github.com/mirage/mirage-crypto/releases/download/v${version}/mirage-crypto-${version}.tbz";
+      hash = "sha256-CVQrzZbB02j/m6iFMQX0wXgdjJTCQA3586wGEO4H5n4=";
+    };
+    doCheck = true;
+    propagatedBuildInputs = [
+      mirage-crypto-rng
+      duration
+      logs
+      mtime
+      lwt
+    ];
+  };
+in
+
 buildDunePackage {
   pname = "dream";
 
diff --git a/pkgs/development/ocaml-modules/dream/httpaf.nix b/pkgs/development/ocaml-modules/dream/httpaf.nix
index 6ba186bceb7a..0b4d8dce6103 100644
--- a/pkgs/development/ocaml-modules/dream/httpaf.nix
+++ b/pkgs/development/ocaml-modules/dream/httpaf.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildDunePackage,
   dream-pure,
   lwt_ppx,
