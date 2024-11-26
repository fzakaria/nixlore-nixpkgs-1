From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: fix fhsenv version
Date: Tue, 26 Nov 2024 20:25:55 +0000
Message-ID: <359399.patch.e762beaaa258@nixpkgs.nixlore.dev>
In-Reply-To: <359399@nixpkgs.nixlore.dev>
References: <359399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359399/commits/e762beaaa258d5d55e693cdca02810a96395bfec
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index bc727e0ebfc5..217717607024 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -12,9 +12,9 @@
   extraEnv ? { }, # Environment variables to pass to Steam
 }:
 let
-  steamEnv = { name, runScript, passthru ? {}, meta ? {} }:
+  steamEnv = { pname, version, runScript, passthru ? {}, meta ? {} }:
   buildFHSEnv {
-    inherit name runScript passthru meta;
+    inherit pname version runScript passthru meta;
 
     multiArch = true;
     includeClosures = true;
@@ -106,14 +106,16 @@ let
     ] ++ extraBwrapArgs;
   };
 in steamEnv {
-  name = "steam";
+  pname = "steam";
+  version = "0.0.0"; # TODO this is not correct
 
   runScript = writeShellScript "steam-wrapped" ''
     exec steam ${extraArgs} "$@"
   '';
 
   passthru.run = steamEnv {
-    name = "steam-run";
+    pname = "steam-run";
+    version = "0.0.0"; # TODO this is not correct
 
     runScript = writeShellScript "steam-run" ''
       if [ $# -eq 0 ]; then
