From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] added options for ozone platform
Date: Thu, 05 Jun 2025 10:08:54 +0000
Message-ID: <414188.patch.0f7126dbcb38@nixpkgs.nixlore.dev>
In-Reply-To: <414188@nixpkgs.nixlore.dev>
References: <414188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414188/commits/0f7126dbcb383cf8e99b2e0a5bfff02ab97cd9f8
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mailspring.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
index a732d5214b5b..d2217a4d5dfa 100644
--- a/nixos/modules/programs/mailspring.nix
+++ b/nixos/modules/programs/mailspring.nix
@@ -37,6 +37,9 @@ let
             ++ lib.optional (settings.log-file != null) "--log-file=${settings.log-file}"
             ++ lib.optional (settings.background != null) "--background=${toString settings.background}"
             ++ lib.optional (settings.safe != null) "--safe=${toString settings.safe}"
+            ++ lib.optional (settings.safe != null) "--safe=${toString settings.safe}"
+            ++ lib.optional (settings.enable-features != null) "--enable-features=${settings.enable-features}"
+            ++ lib.optional (settings.ozone-platform != null) "--ozone-platform=${settings.ozone-platform}"
           )
         }
 
@@ -100,6 +103,18 @@ in
       default = null;
       description = "Do not load packages from the settings 'packages' or 'dev/packages' folders.";
     };
+
+    settings.enable-features = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Enable features flag";
+    };
+
+    settings.ozone-platform = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "OzonePlatform to use";
+    };
   };
 
   config = lib.mkIf config.programs.mailspring.enable {
