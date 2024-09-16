From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msmtp: add passthru.binlore
Date: Mon, 16 Sep 2024 21:23:28 +0000
Message-ID: <342401.patch.bedeae699469@nixpkgs.nixlore.dev>
In-Reply-To: <342401@nixpkgs.nixlore.dev>
References: <342401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342401/commits/bedeae6994699c1f001aceeeb3423ff6918802b4
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider this Nix expression:

  let
    pkgs = import /path/to/nixpkgs { };
  in

  pkgs.resholve.writeScript "msmtp-binlore-test" {
    inputs = [ pkgs.msmtp ];
    interpreter = "${pkgs.lib.getExe pkgs.bash}";
  } ''
    msmtp --version
  ''

Before this change, that expression would fail to build because resholve
used to think that msmtp might be able to execute its arguments. This
commit fixes that problem.
---
 pkgs/applications/networking/msmtp/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 6bd0f38ba6f4..74bdf4ab628b 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -20,6 +20,8 @@
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , systemd
 , withScripts ? true
+, binlore
+, msmtp
 }:
 
 let
@@ -62,6 +64,15 @@ let
       install -Dm444 -t $out/share/doc/msmtp doc/*.example
       ln -s msmtp $out/bin/sendmail
     '';
+
+    passthru = let
+      outOverrideScript = ''
+        execer cannot bin/msmtp
+      '';
+    in {
+      inherit outOverrideScript;
+      binlore.out = binlore.synthesize binaries outOverrideScript;
+    };
   };
 
   scripts = resholve.mkDerivation {
@@ -109,7 +120,6 @@ let
           which
         ] ++ optionals withSystemd [ systemd ];
         execer = [
-          "cannot:${getBin binaries}/bin/msmtp"
           "cannot:${getBin netcat-gnu}/bin/nc"
         ] ++ optionals withSystemd [
           "cannot:${getBin systemd}/bin/systemd-cat"
@@ -135,5 +145,8 @@ if withScripts then
     name = "msmtp-${version}";
     inherit version meta;
     paths = [ binaries scripts ];
-    passthru = { inherit binaries scripts; };
+    passthru = {
+      inherit binaries scripts;
+      binlore.out = binlore.synthesize msmtp binaries.outOverrideScript;
+    };
   } else binaries
