From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: allow port bind < 1024
Date: Tue, 07 May 2024 19:08:42 +0000
Message-ID: <309914.patch.8bb408996da5@nixpkgs.nixlore.dev>
In-Reply-To: <309914@nixpkgs.nixlore.dev>
References: <309914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309914/commits/8bb408996da55745a1ac61b39533bde732ab5fbe
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not particularly happy how this turned out.

miniflux wants to bind on :80 for acme http-01, when `CERT_DOMAIN` is
set to something.

Unfortunately, we cannot test the built-in acme client in
nixos/tests/miniflux, because miniflux inherits
golang.org/x/crypto/acme/autocert's default CA
(acme-v02.api.letsencrypt.org), making it extremely difficult to use
nixos/tests/common/acme/server/default.nix.

Additionally, we cannot make `CAP_NET_BIND_SERVICE` conditional.
While checking for `CERT_DOMAIN` and `PORT` is trivial, we also would
also have to parse and extract the port from `LISTEN_ADDRESS`.

In summary, this fixes two issues in the module:
 1. Use of `CERT_DOMAIN` (for https:// when not running behind a proxy).
 2. Use of a port below 1024 (not necessarily related to acme).
---
 nixos/modules/services/web-apps/miniflux.nix | 5 +++--
 nixos/tests/miniflux.nix                     | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index d65d6db3cdaa..33580fa9a11f 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -103,12 +103,13 @@ in
         RuntimeDirectoryMode = "0750";
         EnvironmentFile = cfg.adminCredentialsFile;
         # Hardening
-        CapabilityBoundingSet = [ "" ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
         DeviceAllow = [ "" ];
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
         PrivateDevices = true;
-        PrivateUsers = true;
+        PrivateUsers = false; # true is incompatible with CAP_NET_BIND_SERVICE
         ProcSubset = "pid";
         ProtectClock = true;
         ProtectControlGroups = true;
diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index 2adf9010051c..03c35825a7e1 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -1,7 +1,7 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }:
 
 let
-  port = 3142;
+  port = 80;
   username = "alice";
   password = "correcthorsebatterystaple";
   defaultPort = 8080;
