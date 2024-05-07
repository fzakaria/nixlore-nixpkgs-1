From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: nixfmt everything maintained by Guanran928
Date: Tue, 07 May 2024 15:44:40 +0000
Message-ID: <309873.patch.8a45805e2b45@nixpkgs.nixlore.dev>
In-Reply-To: <309873@nixpkgs.nixlore.dev>
References: <309873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309873/commits/8a45805e2b4562f607363bc39a42d70ef03a98b3
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mihomo.nix |  9 +-
 nixos/tests/mihomo.nix                       | 75 ++++++++--------
 pkgs/by-name/cl/clash-nyanpasu/package.nix   | 25 +++---
 pkgs/by-name/cl/clash-verge-rev/package.nix  | 17 ++--
 pkgs/by-name/re/resonance/package.nix        | 90 +++++++++++---------
 5 files changed, 118 insertions(+), 98 deletions(-)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index 312530caeaad..54a51d54ea9a 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -2,10 +2,11 @@
 # cfg.configFile contains secrets such as proxy servers' credential!
 # we dont want plaintext secrets in world-readable `/nix/store`.
 
-{ lib
-, config
-, pkgs
-, ...
+{
+  lib,
+  config,
+  pkgs,
+  ...
 }:
 let
   cfg = config.services.mihomo;
diff --git a/nixos/tests/mihomo.nix b/nixos/tests/mihomo.nix
index 472d10050f7f..35fc694200db 100644
--- a/nixos/tests/mihomo.nix
+++ b/nixos/tests/mihomo.nix
@@ -1,44 +1,47 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "mihomo";
-  meta.maintainers = with pkgs.lib.maintainers; [ Guanran928 ];
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "mihomo";
+    meta.maintainers = with pkgs.lib.maintainers; [ Guanran928 ];
 
-  nodes.machine = {
-    environment.systemPackages = [ pkgs.curl ];
+    nodes.machine = {
+      environment.systemPackages = [ pkgs.curl ];
 
-    services.nginx = {
-      enable = true;
-      statusPage = true;
-    };
+      services.nginx = {
+        enable = true;
+        statusPage = true;
+      };
 
-    services.mihomo = {
-      enable = true;
-      configFile = pkgs.writeTextFile {
-        name = "config.yaml";
-        text = ''
-          mixed-port: 7890
-          external-controller: 127.0.0.1:9090
-          authentication:
-          - "user:supersecret"
-        '';
+      services.mihomo = {
+        enable = true;
+        configFile = pkgs.writeTextFile {
+          name = "config.yaml";
+          text = ''
+            mixed-port: 7890
+            external-controller: 127.0.0.1:9090
+            authentication:
+            - "user:supersecret"
+          '';
+        };
       };
     };
-  };
 
-  testScript = ''
-    # Wait until it starts
-    machine.wait_for_unit("nginx.service")
-    machine.wait_for_unit("mihomo.service")
-    machine.wait_for_open_port(80)
-    machine.wait_for_open_port(7890)
-    machine.wait_for_open_port(9090)
+    testScript = ''
+      # Wait until it starts
+      machine.wait_for_unit("nginx.service")
+      machine.wait_for_unit("mihomo.service")
+      machine.wait_for_open_port(80)
+      machine.wait_for_open_port(7890)
+      machine.wait_for_open_port(9090)
 
-    # Proxy
-    machine.succeed("curl --fail --max-time 10 --proxy http://user:supersecret@localhost:7890 http://localhost")
-    machine.succeed("curl --fail --max-time 10 --proxy socks5://user:supersecret@localhost:7890 http://localhost")
-    machine.fail("curl --fail --max-time 10 --proxy http://user:supervillain@localhost:7890 http://localhost")
-    machine.fail("curl --fail --max-time 10 --proxy socks5://user:supervillain@localhost:7890 http://localhost")
+      # Proxy
+      machine.succeed("curl --fail --max-time 10 --proxy http://user:supersecret@localhost:7890 http://localhost")
+      machine.succeed("curl --fail --max-time 10 --proxy socks5://user:supersecret@localhost:7890 http://localhost")
+      machine.fail("curl --fail --max-time 10 --proxy http://user:supervillain@localhost:7890 http://localhost")
+      machine.fail("curl --fail --max-time 10 --proxy socks5://user:supervillain@localhost:7890 http://localhost")
 
-    # Web UI
-    machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
-  '';
-})
+      # Web UI
+      machine.succeed("curl --fail http://localhost:9090") == '{"hello":"clash"}'
+    '';
+  }
+)
diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
index 90da8892b094..c7f445ae87ec 100644
--- a/pkgs/by-name/cl/clash-nyanpasu/package.nix
+++ b/pkgs/by-name/cl/clash-nyanpasu/package.nix
@@ -1,12 +1,11 @@
-{ lib
-, clash-verge
-, mihomo
-, fetchurl
+{
+  lib,
+  clash-verge,
+  mihomo,
+  fetchurl,
 }:
 
-(clash-verge.override {
-  clash-meta = mihomo;
-}).overrideAttrs (old: rec {
+(clash-verge.override { clash-meta = mihomo; }).overrideAttrs (old: rec {
   pname = "clash-nyanpasu";
   version = "1.4.5";
 
@@ -15,9 +14,11 @@
     hash = "sha256-cxaq7Rndf0ytEaqc7CGQix5SOAdsTOoTj1Jlhjr5wEA=";
   };
 
-  meta = old.meta // (with lib; {
-    homepage = "https://github.com/keiko233/clash-nyanpasu";
-    maintainers = with maintainers; [ Guanran928 ];
-    mainProgram = "clash-nyanpasu";
-  });
+  meta =
+    old.meta
+    // (with lib; {
+      homepage = "https://github.com/keiko233/clash-nyanpasu";
+      maintainers = with maintainers; [ Guanran928 ];
+      mainProgram = "clash-nyanpasu";
+    });
 })
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 8fc885c11ad9..66cf77975e1a 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, clash-verge
-, fetchurl
+{
+  lib,
+  clash-verge,
+  fetchurl,
 }:
 
 clash-verge.overrideAttrs (old: rec {
@@ -12,8 +13,10 @@ clash-verge.overrideAttrs (old: rec {
     hash = "sha256-V6W7IJFa8UrbPWPS2tReecZ41oYvAqV4q0NBkkhUHbQ=";
   };
 
-  meta = old.meta // (with lib; {
-    homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
-    maintainers = with maintainers; [ Guanran928 ];
-  });
+  meta =
+    old.meta
+    // (with lib; {
+      homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
+      maintainers = with maintainers; [ Guanran928 ];
+    });
 })
diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
index fe7be58060a3..4e642c2d736c 100644
--- a/pkgs/by-name/re/resonance/package.nix
+++ b/pkgs/by-name/re/resonance/package.nix
@@ -1,25 +1,26 @@
-{ lib
-, cargo
-, dbus
-, desktop-file-utils
-, fetchFromGitHub
-, glib
-, gst_all_1
-, gtk4
-, libadwaita
-, libxml2
-, meson
-, ninja
-, nix-update-script
-, openssl
-, pkg-config
-, python3
-, python3Packages
-, rustPlatform
-, rustc
-, sqlite
-, stdenv
-, wrapGAppsHook4
+{
+  lib,
+  cargo,
+  dbus,
+  desktop-file-utils,
+  fetchFromGitHub,
+  glib,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  libxml2,
+  meson,
+  ninja,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  python3,
+  python3Packages,
+  rustPlatform,
+  rustc,
+  sqlite,
+  stdenv,
+  wrapGAppsHook4,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "resonance";
@@ -49,25 +50,36 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
   ];
 
-  buildInputs = [
-    dbus
-    glib
-    gtk4
-    libadwaita
-    libxml2
-    openssl
-    sqlite
-  ] ++ (with gst_all_1; [
-    gst-libav
-    gst-plugins-bad
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gstreamer
-  ]);
+  buildInputs =
+    [
+      dbus
+      glib
+      gtk4
+      libadwaita
+      libxml2
+      openssl
+      sqlite
+    ]
+    ++ (with gst_all_1; [
+      gst-libav
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gstreamer
+    ]);
 
   preFixup = ''
-    gappsWrapperArgs+=(--prefix PYTHONPATH : ${python3.pkgs.makePythonPath (with python3Packages; [ tqdm mutagen loguru ])})
+    gappsWrapperArgs+=(--prefix PYTHONPATH : ${
+      python3.pkgs.makePythonPath (
+        with python3Packages;
+        [
+          tqdm
+          mutagen
+          loguru
+        ]
+      )
+    })
   '';
 
   passthru.updateScript = nix-update-script { };
