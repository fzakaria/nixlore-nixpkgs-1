From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: add withSystemd option
Date: Sun, 11 May 2025 07:45:10 +0000
Message-ID: <406101.patch.b287bc0d15fd@nixpkgs.nixlore.dev>
In-Reply-To: <406101@nixpkgs.nixlore.dev>
References: <406101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406101/commits/b287bc0d15fd18837f5eb8e55f3bd90938f3e577
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index 5da5d402196b..f16c331bffa8 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -23,6 +23,7 @@
   # RDW only works with NetworkManager, and thus is optional with default off
   enableRDW ? false,
   networkmanager,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 stdenv.mkDerivation rec {
   pname = "tlp";
@@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "TLP_NO_INIT=1"
     "TLP_WITH_ELOGIND=0"
-    "TLP_WITH_SYSTEMD=1"
+    "TLP_WITH_SYSTEMD=${if withSystemd then "1" else "0"}"
 
     "DESTDIR=${placeholder "out"}"
   ];
@@ -97,9 +98,9 @@ stdenv.mkDerivation rec {
           pciutils
           perl
           smartmontools
-          systemd
           util-linux
         ]
+        ++ lib.optional withSystemd systemd
         ++ lib.optional enableRDW networkmanager
         ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform x86_energy_perf_policy) x86_energy_perf_policy
       );
