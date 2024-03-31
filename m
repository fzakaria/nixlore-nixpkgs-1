From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: fix NDK toolchains
Date: Sun, 31 Mar 2024 02:22:17 +0000
Message-ID: <300386.patch.2d8d152eb2ff@nixpkgs.nixlore.dev>
In-Reply-To: <300386@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386/commits/2d8d152eb2ff82cbd7fa729fc5118bcc0f329e7f
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/mobile/androidenv/ndk-bundle/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index a9e1aaca5508..77a88e941cb0 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -6,6 +6,7 @@ let
   runtime_paths = lib.makeBinPath (with pkgsHostHost; [
     coreutils file findutils gawk gnugrep gnused jdk python3 which
   ]) + ":${platform-tools}/platform-tools";
+  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);
 in
 deployAndroidPackage rec {
   inherit package os;
@@ -58,6 +59,14 @@ deployAndroidPackage rec {
     for progname in ndk-build; do
       wrapProgram "$(pwd)/$progname" --prefix PATH : "${runtime_paths}"
     done
+    # wrab executables in toolchains
+    find $out/libexec/android-sdk/ndk/${package.revision}/toolchains -type d -name bin | while read bindir; do
+      find $bindir -maxdepth 1 -type f -executable | while read progname; do
+        wrapProgram "$progname"\
+          --prefix PATH : "${runtime_paths}"\
+          --prefix LD_LIBRARY_PATH : ${lib_paths}
+      done
+    done
 
     # make some executables available in PATH
     mkdir -p $out/bin
