From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/searx: switch from `handleTest` to `runTests`
Date: Wed, 19 Jun 2024 04:46:48 +0000
Message-ID: <320935.patch.931b1bb0f13d@nixpkgs.nixlore.dev>
In-Reply-To: <320935@nixpkgs.nixlore.dev>
References: <320935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320935/commits/931b1bb0f13dd9cff603ca4756d3177c81681a2e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 2 +-
 nixos/tests/searx.nix     | 8 ++------
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 708332a9317b..6b5ee429f9a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -834,7 +834,7 @@ in {
   scrutiny = handleTest ./scrutiny.nix {};
   sddm = handleTest ./sddm.nix {};
   seafile = handleTest ./seafile.nix {};
-  searx = handleTest ./searx.nix {};
+  searx = runTest ./searx.nix;
   seatd = handleTest ./seatd.nix {};
   service-runner = handleTest ./service-runner.nix {};
   sftpgo = runTest ./sftpgo.nix;
diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 02a88f690db7..36ba30c8ea42 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, ...} :
+{ pkgs, ...} :
 
 {
   name = "searx";
@@ -8,8 +8,6 @@ import ./make-test-python.nix ({ pkgs, ...} :
 
   # basic setup: searx running the built-in webserver
   nodes.base = { ... }: {
-    imports = [ ../modules/profiles/minimal.nix ];
-
     services.searx = {
       enable = true;
       environmentFile = pkgs.writeText "secrets" ''
@@ -37,8 +35,6 @@ import ./make-test-python.nix ({ pkgs, ...} :
 
   # fancy setup: run in uWSGI and use nginx as proxy
   nodes.fancy = { config, ... }: {
-    imports = [ ../modules/profiles/minimal.nix ];
-
     services.searx = {
       enable = true;
       # searx refuses to run if unchanged
@@ -111,4 +107,4 @@ import ./make-test-python.nix ({ pkgs, ...} :
               "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/simple/js/leaflet.js >&2"
           )
     '';
-})
+}
