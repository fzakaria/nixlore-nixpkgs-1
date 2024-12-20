From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tt-rss: Add simple test
Date: Fri, 20 Dec 2024 10:59:31 +0000
Message-ID: <366773.patch.eda326aa7f23@nixpkgs.nixlore.dev>
In-Reply-To: <366773@nixpkgs.nixlore.dev>
References: <366773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366773/commits/eda326aa7f230fcf7ed75e0886fb23f2b519a702
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc2afaa16f4b57809ad6c2519223175f116942ab)
---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/web-apps/tt-rss.nix | 22 ++++++++++++++++++++++
 pkgs/servers/tt-rss/default.nix | 16 ++++++++++++++--
 3 files changed, 37 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/web-apps/tt-rss.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1d9f8a3918e..7575341b71cf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -989,6 +989,7 @@ in {
   tsja = handleTest ./tsja.nix {};
   tsm-client-gui = handleTest ./tsm-client-gui.nix {};
   ttyd = handleTest ./web-servers/ttyd.nix {};
+  tt-rss = handleTest ./web-apps/tt-rss.nix {};
   txredisapi = handleTest ./txredisapi.nix {};
   tuptime = handleTest ./tuptime.nix {};
   turbovnc-headless-server = handleTest ./turbovnc-headless-server.nix {};
diff --git a/nixos/tests/web-apps/tt-rss.nix b/nixos/tests/web-apps/tt-rss.nix
new file mode 100644
index 000000000000..7bd4413d7286
--- /dev/null
+++ b/nixos/tests/web-apps/tt-rss.nix
@@ -0,0 +1,22 @@
+import ../make-test-python.nix (
+  { ... }:
+  {
+    name = "tt-rss-nixos";
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.tt-rss = {
+          enable = true;
+          virtualHost = "localhost";
+          selfUrlPath = "http://localhost/";
+          singleUserMode = true;
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("tt-rss.service")
+      machine.succeed("curl -sSfL http://localhost/ | grep 'Tiny Tiny RSS'")
+    '';
+  }
+)
diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index 842fbb7015b4..1eb46a3a4b99 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchgit }:
+{
+  lib,
+  stdenv,
+  fetchgit,
+  nixosTests,
+}:
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
@@ -23,11 +28,18 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru = {
+    inherit (nixosTests) tt-rss;
+  };
+
   meta = with lib; {
     description = "Web-based news feed (RSS/Atom) aggregator";
     license = licenses.gpl2Plus;
     homepage = "https://tt-rss.org";
-    maintainers = with maintainers; [ globin zohl ];
+    maintainers = with maintainers; [
+      globin
+      zohl
+    ];
     platforms = platforms.all;
   };
 }
