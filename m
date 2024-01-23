From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP attempt 1 & 2 at nix-ifying s6-overlay
Date: Tue, 23 Jan 2024 14:20:22 +0000
Message-ID: <283230.patch.26cb71024030@nixpkgs.nixlore.dev>
In-Reply-To: <283230@nixpkgs.nixlore.dev>
References: <283230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283230/commits/26cb71024030a72a5504b6f94fb808b33ef00a78
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/s6-overlay/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/tools/virtualization/s6-overlay/default.nix

diff --git a/pkgs/tools/virtualization/s6-overlay/default.nix b/pkgs/tools/virtualization/s6-overlay/default.nix
new file mode 100644
index 000000000000..1bbe06305f10
--- /dev/null
+++ b/pkgs/tools/virtualization/s6-overlay/default.nix
@@ -0,0 +1,70 @@
+{ lib, stdenv, fetchFromGitHub, fetchurl, glibc, makeWrapper, musl, fetchgit, system, ... }:
+
+let
+  arch = "${system}-musl";
+  skaToolchain = fetchurl {
+    url = "https://skarnet.org/toolchains/cross/${arch}_pc-13.2.0.tar.xz";
+    sha256 = "06nfa8gs9dmsjqhml5hq35ddc7zg4yg1ak1q4sjv5xjpwnp6id4s";
+  };
+  skaLibs = fetchgit {
+    url = "git://git.skarnet.org/skalibs";
+    rev = "v2.14.0.1";
+    sha256 = "sha256-kfJXF41p2jyHt/1m5xNv1QRSvE8sxnSIYfCoFN4xrEk=";
+  };
+  skaExecline = fetchgit {
+    url = "git://git.skarnet.org/execline";
+    rev = "v2.9.4.0";
+    sha256 = "sha256-eettzy++UsE834AfRstEFk61fDpbQxckZFZD00vU4xo=";
+  };
+  skaS6 = fetchgit {
+    url = "git://git.skarnet.org/s6";
+    rev = "v2.12.0.2";
+    sha256 = "sha256-AjptMPiuI0vrGhDXW0Xa0AhVpzHVw2C5vMazBf3yGds=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "s6-overlay";
+  version = "3.1.6.2";
+
+  src = fetchFromGitHub {
+    owner = "just-containers";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-S0WSGuWLHtIr47vHeYkMd2SBo+ez6UlQCBT/cxIE7Xw=";
+  };
+
+  buildInputs = [ makeWrapper 
+  #glibc glibc.static
+  musl ];
+  # attempt at gettings deps from nix: (was too finicky)
+  # buildPhase = ''
+    # mkdir -p $out/sources/${arch}_pc-13.2.0/bin
+    # # Link the actual gcc binary
+    # ln -sf ${gcc}/bin/gcc $out/sources/${arch}_pc-13.2.0/bin/${arch}-gcc
+    # # Create a dummy .tar.xz file & set the modification time .tar.xz file to match the gcc binary (to not trigger make)
+    # touch -r $out/sources/${arch}_pc-13.2.0/bin/${arch}-gcc $out/sources/${arch}_pc-13.2.0.tar.xz
+  buildPhase = ''
+    mkdir -p $out/sources $out/build-x86_64-linux-musl/
+    ln -s ${skaToolchain} $out/sources/${arch}_pc-13.2.0.tar.xz
+    ln -s ${skaLibs} $out/sources/skalibs
+    cp -r ${skaLibs} $out/build-x86_64-linux-musl/skalibs-v2.14.0.1 && rm -rf $out/build-x86_64-linux-musl/skalibs-v2.14.0.1/.git
+    chmod -R u+w $out/build-x86_64-linux-musl/skalibs-v2.14.0.1
+    ln -s ${skaExecline} $out/sources/execline
+    cp -r ${skaExecline} $out/build-x86_64-linux-musl/execline-v2.9.4.0 && rm -rf $out/build-x86_64-linux-musl/execline-v2.9.4.0/.git
+    chmod -R u+w $out/build-x86_64-linux-musl/execline-v2.9.4.0
+    ln -s ${skaS6} $out/sources/s6
+    cp -r ${skaS6} $out/build-x86_64-linux-musl/s6-v2.12.0.2 && rm -rf $out/build-x86_64-linux-musl/s6-v2.12.0.2/.git
+    chmod -R u+w $out/build-x86_64-linux-musl/s6-v2.12.0.2
+
+    # false
+    make -d all ARCH=${arch} OUTPUT=$out
+  '';
+
+  meta = with lib; {
+    description = "s6-overlay -  s6 overlay for containers (includes execline, s6-linux-utils & a custom init)";
+    homepage = "https://github.com/just-containers/s6-overlay";
+    license = licenses.isc;
+    maintainers = with maintainers; [ tennox ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e481a780c3ce..7be4013c1271 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25014,6 +25014,8 @@ with pkgs;
     tipidee
     utmps;
 
+  s6-overlay = callPackage ../tools/virtualization/s6-overlay { };
+
   kgt = callPackage ../development/tools/kgt {
     inherit (skawarePackages) cleanPackaging;
   };
