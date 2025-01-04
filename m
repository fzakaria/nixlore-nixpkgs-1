From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alsa-utils: add udev rules test
Date: Sat, 04 Jan 2025 20:22:48 +0000
Message-ID: <370961.patch.2668596290a5@nixpkgs.nixlore.dev>
In-Reply-To: <370961@nixpkgs.nixlore.dev>
References: <370961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370961/commits/2668596290a5e650930d9e87b17d4873d6ae9986
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-utils/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index 5865ccbee365..bab1731ea3c7 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -17,6 +17,8 @@
   withPipewireLib ? true,
   symlinkJoin,
   coreutils,
+  testers,
+  alsa-utils,
 }:
 
 let
@@ -75,6 +77,15 @@ stdenv.mkDerivation rec {
     url = "https://www.alsa-project.org/files/pub/utils/";
   };
 
+  passthru.tests.udev-rules = testers.runNixOSTest {
+    name = pname + "-udev-rules";
+    nodes.machine = {
+      services.udev.packages = [ alsa-utils ];
+    };
+    # the udev rules are checked during generation the machine
+    testScript = "machine.start()";
+  };
+
   meta = with lib; {
     homepage = "http://www.alsa-project.org/";
     description = "ALSA, the Advanced Linux Sound Architecture utils";
