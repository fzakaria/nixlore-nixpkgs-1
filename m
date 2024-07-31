From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss-bridge: Add simple NixOS test
Date: Wed, 31 Jul 2024 13:21:24 +0000
Message-ID: <331291.patch.b444a0e02853@nixpkgs.nixlore.dev>
In-Reply-To: <331291@nixpkgs.nixlore.dev>
References: <331291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331291/commits/b444a0e0285386f27b5305e411d132a8dbfbdd07
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a simple test that starts rss-bridge and tries to fetch the feed of
a demo bridge. On success we know the system setup (web server, PHP) and
rss-bridge are working fine. Internet access is avoided by using a demo
bridge.
---
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/web-apps/rss-bridge.nix          | 22 ++++++++++++++++++++
 pkgs/servers/web-apps/rss-bridge/default.nix |  6 +++++-
 3 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/web-apps/rss-bridge.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f52b731ec228..76ca098e6832 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -847,6 +847,7 @@ in {
   rshim = handleTest ./rshim.nix {};
   rspamd = handleTest ./rspamd.nix {};
   rspamd-trainer = handleTest ./rspamd-trainer.nix {};
+  rss-bridge = handleTest ./web-apps/rss-bridge.nix {};
   rss2email = handleTest ./rss2email.nix {};
   rstudio-server = handleTest ./rstudio-server.nix {};
   rsyncd = handleTest ./rsyncd.nix {};
diff --git a/nixos/tests/web-apps/rss-bridge.nix b/nixos/tests/web-apps/rss-bridge.nix
new file mode 100644
index 000000000000..16ab6cd8b584
--- /dev/null
+++ b/nixos/tests/web-apps/rss-bridge.nix
@@ -0,0 +1,22 @@
+{ pkgs, ... }:
+{
+  name = "rss-bridge";
+  meta.maintainers = with pkgs.lib.maintainers; [ mynacol ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.rss-bridge = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_unit("phpfpm-rss-bridge.service")
+
+    # check for successful feed download
+    machine.succeed("curl -sS -f 'http://localhost/?action=display&bridge=DemoBridge&context=testCheckbox&format=Atom'")
+  '';
+}
diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
index 9f64313c4de0..b44ebf088eab 100644
--- a/pkgs/servers/web-apps/rss-bridge/default.nix
+++ b/pkgs/servers/web-apps/rss-bridge/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "rss-bridge";
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     cp -R ./* $out
   '';
 
+  passthru.tests = {
+    basic-functionality = nixosTests.rss-bridge;
+  };
+
   meta = with lib; {
     description = "RSS feed for websites missing it";
     homepage = "https://github.com/RSS-Bridge/rss-bridge";
