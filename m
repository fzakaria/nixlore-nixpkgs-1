From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tectonic: 0.15.0 -> 0.15.0-unstable-2025-02-21
Date: Sun, 23 Feb 2025 21:29:25 +0000
Message-ID: <384610.patch.bb8a110eb9a5@nixpkgs.nixlore.dev>
In-Reply-To: <384610@nixpkgs.nixlore.dev>
References: <384610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384610/commits/bb8a110eb9a5b2dd39aed32caea2516caa7cbeae
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/te/tectonic-unwrapped/package.nix | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 197568c236d5..25d879be0f44 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -16,40 +16,22 @@
   openssl,
   pkg-config,
   icu,
-  fetchpatch2,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "tectonic";
-  version = "0.15.0";
+  # https://github.com/tectonic-typesetting/tectonic/issues/1263
+  version = "0.15.0-unstable-2025-02-21";
 
   src = fetchFromGitHub {
     owner = "tectonic-typesetting";
     repo = "tectonic";
-    rev = "tectonic@${version}";
-    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
+    rev = "c2ae25ff1facd9e9cce31b48944b867773f709ec";
+    sha256 = "sha256-cDCJ1Tu2lA4KvN2EBUtT0MvMtkejd8YAoNRkNeoreEc=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/tectonic-typesetting/tectonic/pull/1155
-      name = "1155-fix-endless-reruns-when-generating-bbl";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/fbb145cd079497b8c88197276f92cb89685b4d54.patch";
-      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
-    })
-  ];
-
-  cargoPatches = [
-    (fetchpatch2 {
-      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
-      name = "1202-fix-build-with-rust-1_80";
-      url = "https://github.com/tectonic-typesetting/tectonic/commit/6b49ca8db40aaca29cb375ce75add3e575558375.patch";
-      hash = "sha256-i1L3XaSuBbsmgOSXIWVqr6EHlHGs8A+6v06kJ3C50sk=";
-    })
-  ];
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
+  cargoHash = "sha256-dBthzRS+9wqKCwmo5cY/ynTdfIPK3QCsbZ2vAQ8q7aM=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -75,6 +57,13 @@ rustPlatform.buildRustPackage rec {
     '';
 
   doCheck = true;
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+  checkFlags = [
+    # https://github.com/tectonic-typesetting/tectonic/issues/1263
+    "--skip=tests::no_segfault_after_failed_compilation"
+  ];
 
   meta = {
     description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
