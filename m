From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Fix locale archive path
Date: Sun, 19 Jan 2025 13:44:34 +0000
Message-ID: <375062.patch.6bb23b89018f@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062/commits/6bb23b89018fe03d68b7ee056d786dd2fe9143ae
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #267101.

Original fix by @csarn
<https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-2284844496>.
---
 nixos/modules/config/i18n.nix | 10 ++++++++--
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/i18n.nix          | 34 ++++++++++++++++++++++++++++++++++
 3 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/i18n.nix

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 515805ef5b1b..09e63a77e043 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -95,10 +95,16 @@
         LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
       } // config.i18n.extraLocaleSettings;
 
-    systemd.globalEnvironment = lib.mkIf (config.i18n.supportedLocales != []) {
-      LOCALE_ARCHIVE = "${config.i18n.glibcLocales}/lib/locale/locale-archive";
+    systemd = {
+      globalEnvironment = lib.mkIf (config.i18n.supportedLocales != []) {
+        LOCALE_ARCHIVE = "${config.i18n.glibcLocales}/lib/locale/locale-archive";
+      };
+      tmpfiles.rules = [
+        "L /usr/lib/locale/locale-archive - - - - /run/current-system/sw/lib/locale/locale-archive"
+      ];
     };
 
+
     # ‘/etc/locale.conf’ is used by systemd.
     environment.etc."locale.conf".source = pkgs.writeText "locale.conf"
       ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 622d43d4080b..ae85771ed1c3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -460,6 +460,7 @@ in {
   hound = handleTest ./hound.nix {};
   hub = handleTest ./git/hub.nix {};
   hydra = handleTest ./hydra {};
+  i18n = handleTest ./i18n.nix {};
   i3wm = handleTest ./i3wm.nix {};
   icingaweb2 = handleTest ./icingaweb2.nix {};
   ifm = handleTest ./ifm.nix {};
diff --git a/nixos/tests/i18n.nix b/nixos/tests/i18n.nix
new file mode 100644
index 000000000000..c61ad79800f6
--- /dev/null
+++ b/nixos/tests/i18n.nix
@@ -0,0 +1,34 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  let
+    nodeName = "machine";
+  in
+  {
+    name = "localectl-locale-list";
+
+    nodes.${nodeName} =
+      {
+        config,
+        pkgs,
+        options,
+        ...
+      }:
+      {
+        i18n.supportedLocales = options.i18n.supportedLocales.default ++ [ "nb_NO.UTF-8/UTF-8" ];
+      };
+
+    testScript = ''
+      start_all()
+
+      expected_locale_list = """C.UTF-8
+      en_US.UTF-8
+      nb_NO.UTF-8
+      """
+      actual_locale_list = ${nodeName}.succeed("localectl list-locales")
+
+      assert (
+          expected_locale_list == actual_locale_list
+      ), f"Expected locale list\n{expected_locale_list}\n, but got\n{actual_locale_list}"
+    '';
+  }
+)
