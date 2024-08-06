From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spidermonkey_102: remove
Date: Tue, 06 Aug 2024 23:40:58 +0000
Message-ID: <332855.patch.a93bc09c27cd@nixpkgs.nixlore.dev>
In-Reply-To: <332855@nixpkgs.nixlore.dev>
References: <332855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332855/commits/a93bc09c27cd9e8c80428c3ca1faeab0fd218193
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL since 2023/09
---
 pkgs/development/interpreters/spidermonkey/102.nix | 4 ----
 pkgs/top-level/aliases.nix                         | 1 +
 pkgs/top-level/all-packages.nix                    | 3 ---
 3 files changed, 1 insertion(+), 7 deletions(-)
 delete mode 100644 pkgs/development/interpreters/spidermonkey/102.nix

diff --git a/pkgs/development/interpreters/spidermonkey/102.nix b/pkgs/development/interpreters/spidermonkey/102.nix
deleted file mode 100644
index ae60e0206789..000000000000
--- a/pkgs/development/interpreters/spidermonkey/102.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "102.15.1";
-  hash = "sha512-vbZrT7ViKvPmBYCjvNRk2Y7xPLONasbJ5fwEblZ6ADzwgBJdd0iVDJHEQv3l6AJMUMQYDS9VGqNSgWCjwFrhhw==";
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 94cccc0943c1..70fecb5f6a53 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1401,6 +1401,7 @@ mapAliases ({
   spice-gtk_libsoup2 = throw "'spice-gtk_libsoup2' has been renamed to/replaced by 'spice-gtk'"; # Added 2023-02-21
   # spidermonkey is not ABI upwards-compatible, so only allow this for nix-shell
   spidermonkey = spidermonkey_78; # Added 2020-10-09
+  spidermonkey_102 = throw "'spidermonkey_102' is EOL since 2023/03"; # Added 2024-08-07
   spotify-tui = throw "'spotify-tui' has been removed, as it was broken and unmaintained"; # Added 2024-03-12
   spotify-unwrapped = spotify; # added 2022-11-06
   spring-boot = spring-boot-cli; # added 2020-04-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0bcc33bd2a1..0ea27ae85807 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17128,9 +17128,6 @@ with pkgs;
   spidermonkey_91 = callPackage ../development/interpreters/spidermonkey/91.nix {
     inherit (darwin) libobjc;
   };
-  spidermonkey_102 = callPackage ../development/interpreters/spidermonkey/102.nix {
-    inherit (darwin) libobjc;
-  };
   spidermonkey_115 = callPackage ../development/interpreters/spidermonkey/115.nix {
     inherit (darwin) libobjc;
   };
