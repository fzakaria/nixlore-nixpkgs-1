From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ocamlPackages.mirage-crypto-rng-miou-unit: init at 2.0.1
Date: Fri, 06 Jun 2025 15:08:23 +0000
Message-ID: <414541.patch.03f33489e53a@nixpkgs.nixlore.dev>
In-Reply-To: <414541@nixpkgs.nixlore.dev>
References: <414541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414541/commits/03f33489e53ac1f6ca41796e4db6d15978ad83f1
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mirage-crypto/rng-miou-unix.nix           | 39 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
new file mode 100644
index 000000000000..ec4d18a9597f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
@@ -0,0 +1,39 @@
+{
+  buildDunePackage,
+  mirage-crypto-rng,
+  miou,
+  logs,
+  duration,
+  mtime,
+  digestif,
+  ohex,
+}:
+
+buildDunePackage {
+  pname = "mirage-crypto-rng-miou-unix";
+
+  inherit (mirage-crypto-rng) version src;
+
+  doCheck = true;
+  checkInputs = [
+
+  ];
+
+  propagatedBuildInputs = [
+    miou
+    logs
+    mirage-crypto-rng
+    duration
+    mtime
+    digestif
+    ohex
+  ];
+
+  meta = mirage-crypto-rng.meta // {
+    description = "Feed the entropy source in an miou.unix-friendly way";
+    longDescription = ''
+      Mirage-crypto-rng-miou-unix feeds the entropy source for Mirage_crypto_rng-based
+      random number generator implementations, in an miou.unix-friendly way.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 83707c4f1ebd..fbfa6c3f3f64 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1288,6 +1288,10 @@ let
           callPackage ../development/ocaml-modules/mirage-crypto/rng-mirage.nix
             { };
 
+        mirage-crypto-rng-miou-unix =
+          callPackage ../development/ocaml-modules/mirage-crypto/rng-miou-unix.nix
+            { };
+
         mirage-device = callPackage ../development/ocaml-modules/mirage-device { };
 
         mirage-flow = callPackage ../development/ocaml-modules/mirage-flow { };
