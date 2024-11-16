From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/i18n: warn when the user has a badly-configured supportedLocales
Date: Sat, 16 Nov 2024 15:03:47 +0000
Message-ID: <356477.patch.0f13f78d026a@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477/commits/0f13f78d026a556b894cdcc66d0dae276e305da1
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/i18n.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 8aba9e9f9c92..0a46c193b473 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -103,6 +103,29 @@
   ###### implementation
 
   config = {
+    warnings =
+      lib.optional
+        (
+          (lib.subtractLists config.i18n.supportedLocales (
+            builtins.map
+              (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
+              (
+                [ config.i18n.defaultLocale ]
+                ++ config.i18n.extraLocales
+                ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
+              )
+          )) != [ ]
+        )
+        ''
+          `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
+          and it seems you are using `i18n.supportedLocales` and forgot to
+          include some locales specified in `i18n.defaultLocale`,
+          `i18n.extraLocales` or `i18n.extraLocaleSettings`.
+
+          If you're trying to install additional locales not specified in
+          `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding
+          only those locales to `i18n.extraLocales`.
+        '';
 
     environment.systemPackages =
       # We increase the priority a little, so that plain glibc in systemPackages can't win.
