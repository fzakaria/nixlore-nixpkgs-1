From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scion: changes for 0.12
Date: Wed, 18 Jun 2025 08:52:16 +0000
Message-ID: <417777.patch.b1b384ccb3b0@nixpkgs.nixlore.dev>
In-Reply-To: <417777@nixpkgs.nixlore.dev>
References: <417777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417777/commits/b1b384ccb3b0c263ab7d1c0e692524733cefc889
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the necessary changes for updating to 0.12, which supports dispatcherless operation by foregoing the dispatcher's unix socket in favour of UDP
---
 nixos/modules/services/networking/scion/scion-control.nix    | 1 -
 nixos/modules/services/networking/scion/scion-daemon.nix     | 1 -
 nixos/modules/services/networking/scion/scion-dispatcher.nix | 3 +--
 nixos/tests/scion/freestanding-deployment/topology1.json     | 1 +
 nixos/tests/scion/freestanding-deployment/topology2.json     | 1 +
 nixos/tests/scion/freestanding-deployment/topology3.json     | 1 +
 nixos/tests/scion/freestanding-deployment/topology4.json     | 1 +
 nixos/tests/scion/freestanding-deployment/topology5.json     | 1 +
 8 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion-control.nix b/nixos/modules/services/networking/scion/scion-control.nix
index f0550f32cb1f..316b6ba67885 100644
--- a/nixos/modules/services/networking/scion/scion-control.nix
+++ b/nixos/modules/services/networking/scion/scion-control.nix
@@ -16,7 +16,6 @@ let
     general = {
       id = "cs";
       config_dir = "/etc/scion";
-      reconnect_to_dispatcher = true;
     };
     beacon_db = {
       connection = "${connectionDir}/scion-control/control.beacon.db";
diff --git a/nixos/modules/services/networking/scion/scion-daemon.nix b/nixos/modules/services/networking/scion/scion-daemon.nix
index 36bd78bf5665..cad896986a3d 100644
--- a/nixos/modules/services/networking/scion/scion-daemon.nix
+++ b/nixos/modules/services/networking/scion/scion-daemon.nix
@@ -16,7 +16,6 @@ let
     general = {
       id = "sd";
       config_dir = "/etc/scion";
-      reconnect_to_dispatcher = true;
     };
     path_db = {
       connection = "${connectionDir}/scion-daemon/sd.path.db";
diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
index a6559487a19b..f10c04ab37f5 100644
--- a/nixos/modules/services/networking/scion/scion-dispatcher.nix
+++ b/nixos/modules/services/networking/scion/scion-dispatcher.nix
@@ -14,8 +14,7 @@ let
   defaultConfig = {
     dispatcher = {
       id = "dispatcher";
-      socket_file_mode = "0770";
-      application_socket = "/dev/shm/dispatcher/default.sock";
+      local_udp_forwarding = true;
     };
     log.console = {
       level = "info";
diff --git a/nixos/tests/scion/freestanding-deployment/topology1.json b/nixos/tests/scion/freestanding-deployment/topology1.json
index de51515eebc2..9494121421a0 100644
--- a/nixos/tests/scion/freestanding-deployment/topology1.json
+++ b/nixos/tests/scion/freestanding-deployment/topology1.json
@@ -1,4 +1,5 @@
 {
+  "dispatched_ports": "31000-32767",
   "attributes": [
     "core"
   ],
diff --git a/nixos/tests/scion/freestanding-deployment/topology2.json b/nixos/tests/scion/freestanding-deployment/topology2.json
index f8e10d5d1f75..d576ea6ed307 100644
--- a/nixos/tests/scion/freestanding-deployment/topology2.json
+++ b/nixos/tests/scion/freestanding-deployment/topology2.json
@@ -1,4 +1,5 @@
 {
+  "dispatched_ports": "31000-32767",
   "attributes": [
     "core"
   ],
diff --git a/nixos/tests/scion/freestanding-deployment/topology3.json b/nixos/tests/scion/freestanding-deployment/topology3.json
index 53cee431885b..8f9a8bd260a9 100644
--- a/nixos/tests/scion/freestanding-deployment/topology3.json
+++ b/nixos/tests/scion/freestanding-deployment/topology3.json
@@ -1,4 +1,5 @@
 {
+  "dispatched_ports": "31000-32767",
   "attributes": [
     "core"
   ],
diff --git a/nixos/tests/scion/freestanding-deployment/topology4.json b/nixos/tests/scion/freestanding-deployment/topology4.json
index 0526c1f1edd6..6dc847b1711d 100644
--- a/nixos/tests/scion/freestanding-deployment/topology4.json
+++ b/nixos/tests/scion/freestanding-deployment/topology4.json
@@ -1,4 +1,5 @@
 {
+  "dispatched_ports": "31000-32767",
   "attributes": [],
   "isd_as": "42-ffaa:1:4",
   "mtu": 1472,
diff --git a/nixos/tests/scion/freestanding-deployment/topology5.json b/nixos/tests/scion/freestanding-deployment/topology5.json
index 1326bd3c2955..8bbb2eac72fc 100644
--- a/nixos/tests/scion/freestanding-deployment/topology5.json
+++ b/nixos/tests/scion/freestanding-deployment/topology5.json
@@ -1,4 +1,5 @@
 {
+  "dispatched_ports": "31000-32767",
   "attributes": [],
   "isd_as": "42-ffaa:1:5",
   "mtu": 1472,
