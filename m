From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.bytesrw: init at 0.1.0
Date: Sun, 06 Jul 2025 17:00:24 +0000
Message-ID: <422974.patch.87b82644db67@nixpkgs.nixlore.dev>
In-Reply-To: <422974@nixpkgs.nixlore.dev>
References: <422974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422974/commits/87b82644db67d6ec811ab6652606a5e86ae18c22
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bytesrw/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bytesrw/default.nix

diff --git a/pkgs/development/ocaml-modules/bytesrw/default.nix b/pkgs/development/ocaml-modules/bytesrw/default.nix
new file mode 100644
index 000000000000..4894c14df29f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bytesrw/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchzip,
+  libblake3,
+  libmd,
+  xxHash,
+  zlib,
+  zstd,
+  buildTopkgPackage,
+}:
+
+buildTopkgPackage rec {
+  pname = "bytesrw";
+  version = "0.1.0";
+
+  minimalOCamlVersion = "4.14.0";
+
+  src = fetchzip {
+    url = "https://erratique.ch/software/bytesrw/releases/bytesrw-${version}.tbz";
+    hash = "sha256-leH3uo5Q8ba22A/Mbl9pio0tW/IxCTGp77Cra7l4D80=";
+  };
+
+  # docs say these are optional, but buildTopkgPackage doesn’t handle missing
+  # dependencies
+
+  buildInputs = [
+    libblake3
+    libmd
+    xxHash
+    zlib
+    zstd
+  ];
+
+  meta = {
+    description = "composable, memory efficient, byte stream readers and writers compatible with effect-based concurrency";
+    longDescription = ''
+      Bytesrw extends the OCaml Bytes module with composable, memory efficient,
+      byte stream readers and writers compatible with effect-based concurrency.
+
+      Except for byte slice life-times, these abstractions intentionnaly
+      separate away ressource management and the specifics of reading and
+      writing bytes.
+    '';
+    homepage = "https://erratique.ch/software/bytesrw";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5ccb767f9f93..5be7ecaf6532 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -141,6 +141,8 @@ let
 
         bwd = callPackage ../development/ocaml-modules/bwd { };
 
+        bytesrw = callPackage ../development/ocaml-modules/bytesrw { };
+
         bytestring = callPackage ../development/ocaml-modules/bytestring { };
 
         bz2 = callPackage ../development/ocaml-modules/bz2 { };
