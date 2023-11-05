From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] slimserver: cleanup unused perl modules
Date: Sun, 05 Nov 2023 01:51:11 +0000
Message-ID: <265556.patch.713a7d7fa030@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556/commits/713a7d7fa030c5135ed00620a92cf4b5cd45abb6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 94c01fd8e981..56db7c48c7c7 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -1,5 +1,6 @@
 { faad2
 , fetchFromGitHub
+, fetchurl
 , flac
 , lame
 , lib
@@ -33,8 +34,16 @@ perlPackages.buildPerlPackage rec {
   buildInputs = [ perlPackages.CryptOpenSSLRSA perlPackages.IOSocketSSL ];
 
   prePatch = ''
+    # remove vendored binaries
     rm -rf Bin
 
+    # remove modules for other versions of perl
+    for x in $(ls CPAN/arch); do
+      if [ "$x" != "${lib.versions.majorMinor perlPackages.perl.version}" ]; then
+        rm -rf "CPAN/arch/$x"
+      fi
+    done
+
     ${lib.optionalString (!enableUnfreeFirmware) ''
       # remove unfree firmware
       rm -rf Firmware
