From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] eris-go: add FUSE mountpoint option to modular service
Date: Wed, 26 Mar 2025 09:32:37 +0000
Message-ID: <393345.patch.07383b42a38a@nixpkgs.nixlore.dev>
In-Reply-To: <393345@nixpkgs.nixlore.dev>
References: <393345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393345/commits/07383b42a38a0c916b6aaf6a6dfce80dcadff0a7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/eris-server-modular.nix |  2 ++
 pkgs/by-name/er/eris-go/service.nix | 24 +++++++++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/eris-server-modular.nix b/nixos/tests/eris-server-modular.nix
index 13578af9770f..b2d19b92f17d 100644
--- a/nixos/tests/eris-server-modular.nix
+++ b/nixos/tests/eris-server-modular.nix
@@ -18,6 +18,8 @@
           decode = true;
           listenHttp = "[::1]:80";
           backends = [ "badger+file:///var/cache/eris.badger?get&put" ];
+          mountpoint = "/eris";
+          securityWrapperDir = config.security.wrapperDir;
         };
       };
     };
diff --git a/pkgs/by-name/er/eris-go/service.nix b/pkgs/by-name/er/eris-go/service.nix
index d67022effaf8..ae1eee6e95ad 100644
--- a/pkgs/by-name/er/eris-go/service.nix
+++ b/pkgs/by-name/er/eris-go/service.nix
@@ -61,6 +61,24 @@ in
         "coap+tcp://eris.example.com:5683?get"
       ];
     };
+
+    mountpoint = lib.mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      example = "/eris";
+      description = ''
+        Mountpoint for FUSE namespace that exposes "urn:eris:…" files.
+      '';
+    };
+
+    securityWrapperDir = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        Path of a directory directory containing the fusermount3 executable.
+        Required when the mountpoint option is set.
+      '';
+      example = lib.literalExample "config.sercurity.wrappedDir";
+    };
   };
 
   config = {
@@ -85,10 +103,14 @@ in
           "--http"
           cfg.listenHttp
         ])
+        ++ (lib.optionals (cfg.mountpoint != null) [
+          "--mountpoint"
+          cfg.mountpoint
+        ])
         ++ (lib.optional cfg.decode "--decode");
       environment = {
         ERIS_STORE_URL = toString cfg.backends;
-      };
+      } // (lib.optionalAttrs (cfg.mountpoint != null) { PATH = cfg.securityWrapperDir; });
     };
 
     systemd.service = {
