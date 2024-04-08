From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscache: Add option to put extra files into the chroot
Date: Mon, 08 Apr 2024 00:35:48 +0000
Message-ID: <302458.patch.0ff8df7b2d5b@nixpkgs.nixlore.dev>
In-Reply-To: <302458@nixpkgs.nixlore.dev>
References: <302458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302458/commits/0ff8df7b2d5b7a0f9b73b77b1bfad35652e88528
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/dnscache.nix  | 67 +++++++++++++------
 1 file changed, 45 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index f360aa86c7b8..2f94e4ab5c99 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -7,30 +7,40 @@
 let
   cfg = config.services.dnscache;
 
-  dnscache-root = pkgs.runCommand "dnscache-root" { preferLocalBuild = true; } ''
-    mkdir -p $out/{servers,ip}
+  dnscache-root =
+    pkgs.runCommand "dnscache-root"
+      {
+        preferLocalBuild = true;
+        inherit (cfg) extraRootFiles;
+      }
+      ''
+        mkdir -p $out/{servers,ip}
 
-    ${lib.concatMapStrings (ip: ''
-      touch "$out/ip/"${lib.escapeShellArg ip}
-    '') cfg.clientIps}
-
-    ${lib.concatStrings (
-      lib.mapAttrsToList (host: ips: ''
         ${lib.concatMapStrings (ip: ''
-          echo ${lib.escapeShellArg ip} >> "$out/servers/"${lib.escapeShellArg host}
-        '') ips}
-      '') cfg.domainServers
-    )}
-
-    # if a list of root servers was not provided in config, copy it
-    # over. (this is also done by dnscache-conf, but we 'rm -rf
-    # /var/lib/dnscache/root' below & replace it wholesale with this,
-    # so we have to ensure servers/@ exists ourselves.)
-    if [ ! -e $out/servers/@ ]; then
-      # symlink does not work here, due chroot
-      cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;
-    fi
-  '';
+          touch "$out/ip/"${lib.escapeShellArg ip}
+        '') cfg.clientIps}
+
+        ${lib.concatStrings (
+          lib.mapAttrsToList (host: ips: ''
+            ${lib.concatMapStrings (ip: ''
+              echo ${lib.escapeShellArg ip} >> "$out/servers/"${lib.escapeShellArg host}
+            '') ips}
+          '') cfg.domainServers
+        )}
+
+        # if a list of root servers was not provided in config, copy it
+        # over. (this is also done by dnscache-conf, but we 'rm -rf
+        # /var/lib/dnscache/root' below & replace it wholesale with this,
+        # so we have to ensure servers/@ exists ourselves.)
+        if [ ! -e $out/servers/@ ]; then
+          # symlink does not work here, due chroot
+          cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;
+        fi
+
+        if [ -n "$extraRootFiles" ] ; then
+           cp "$extraRootFiles"/* $out
+        fi
+      '';
 
 in
 {
@@ -75,6 +85,19 @@ in
             "example.com" = ["192.168.100.100"];
           }
         '';
+
+      };
+
+      extraRootFiles = mkOption {
+        default = null;
+        type = types.nullOr types.pathInStore;
+        description = lib.mdDoc ''
+          Directory with additional files to copy into the server chroot.
+
+          Vanilla dnscahe does not recognize any files other than those managed by other
+          options of this service, but that option might be necessary if additional
+          patches were applied to the "djbdns" package via nixpkgs overlay.
+        '';
       };
 
       forwardOnly = lib.mkOption {
