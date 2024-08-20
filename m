From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] windowmaker.dockapps.dockapps-sources: init at 0-unstable-2023-10-11
Date: Tue, 20 Aug 2024 01:10:51 +0000
Message-ID: <335961.patch.0ee3f3d94e9b@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/0ee3f3d94e9be70ee11891b949af00342b4f22ab
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wi/windowmaker/dockapps/dockapps-sources.nix     | 12 ++++++++++++
 pkgs/by-name/wi/windowmaker/package.nix              |  7 +++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/dockapps-sources.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/dockapps-sources.nix b/pkgs/by-name/wi/windowmaker/dockapps/dockapps-sources.nix
new file mode 100644
index 000000000000..f033606603e3
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/dockapps-sources.nix
@@ -0,0 +1,12 @@
+{ fetchFromRepoOrCz }:
+
+# We are interested in the pristine sources; installation phases are not needed
+# here
+fetchFromRepoOrCz {
+  pname = "dockapps-sources";
+  version = "0-unstable-2023-10-11"; # Shall correspond to rev below
+  repo = "dockapps";
+  rev = "1bbb32008ecb58acaec9ea70e00b4ea1735408fc";
+  hash = "sha256-BLUDe/cIIuh9mCtafbcBSDatUXSRD83FeyYhcbem5FU=";
+}
+# TODO: update script
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 2a4fe5323ebe..7e8e81d037eb 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -64,6 +64,13 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-x"
   ];
 
+  passthru = {
+    dockapps = lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ./dockapps;
+    };
+  };
+
   meta = {
     homepage = "http://windowmaker.org/";
     description = "NeXTSTEP-like window manager";
