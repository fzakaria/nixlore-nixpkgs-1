From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ostree: add composefs support
Date: Fri, 08 Nov 2024 14:15:32 +0000
Message-ID: <354498.patch.0feebd4a7645@nixpkgs.nixlore.dev>
In-Reply-To: <354498@nixpkgs.nixlore.dev>
References: <354498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354498/commits/0feebd4a76451724f434662b12d184345e77c341
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ostree-full/package.nix | 7 +++++++
 pkgs/by-name/os/ostree/package.nix      | 8 ++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/os/ostree-full/package.nix

diff --git a/pkgs/by-name/os/ostree-full/package.nix b/pkgs/by-name/os/ostree-full/package.nix
new file mode 100644
index 000000000000..c1c4d952b7e3
--- /dev/null
+++ b/pkgs/by-name/os/ostree-full/package.nix
@@ -0,0 +1,7 @@
+{
+  ostree,
+}:
+
+ostree.override {
+  withComposefs = true;
+}
diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
index dff3820b4112..3bed8333cb25 100644
--- a/pkgs/by-name/os/ostree/package.nix
+++ b/pkgs/by-name/os/ostree/package.nix
@@ -33,6 +33,10 @@
 , docbook-xsl-nons
 , docbook_xml_dtd_42
 , python3
+
+  # Optional ComposeFS support
+, withComposefs ? false
+, composefs
 }:
 
 let
@@ -87,6 +91,8 @@ in stdenv.mkDerivation rec {
     # for installed tests
     testPython
     gjs
+  ] ++ lib.optionals withComposefs [
+    (lib.getDev composefs)
   ];
 
   enableParallelBuilding = true;
@@ -97,6 +103,8 @@ in stdenv.mkDerivation rec {
     "--with-systemdsystemgeneratordir=${placeholder "out"}/lib/systemd/system-generators"
     "--enable-installed-tests"
     "--with-ed25519-libsodium"
+  ] ++ lib.optionals withComposefs [
+    "--with-composefs"
   ];
 
   makeFlags = [
