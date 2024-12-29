From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] makeDesktopItem: allow configuring output directory
Date: Sun, 29 Dec 2024 02:56:23 +0000
Message-ID: <368983.patch.318278aaa4c1@nixpkgs.nixlore.dev>
In-Reply-To: <368983@nixpkgs.nixlore.dev>
References: <368983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368983/commits/318278aaa4c14976766ba3ad2b7fa6c9dbde655b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-desktopitem/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index 0176a3b76990..ed98e084189c 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -11,6 +11,7 @@
 lib.makeOverridable (
   {
     name, # The name of the desktop file
+    destination ? "/share/applications",
     type ? "Application",
     # version is hardcoded
     desktopName, # The name of the application
@@ -135,7 +136,7 @@ lib.makeOverridable (
   in
   writeTextFile {
     name = "${name}.${extension}";
-    destination = "/share/applications/${name}.${extension}";
+    destination = "${destination}/${name}.${extension}";
     text = builtins.concatStringsSep "\n" content;
     checkPhase = ''${buildPackages.desktop-file-utils}/bin/desktop-file-validate "$target"'';
   }
