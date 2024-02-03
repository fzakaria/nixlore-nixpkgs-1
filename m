From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeDesktopItem: Allow passing arguments to `writeTextFile`
Date: Sat, 03 Feb 2024 23:58:55 +0000
Message-ID: <286182.patch.7b6676237d33@nixpkgs.nixlore.dev>
In-Reply-To: <286182@nixpkgs.nixlore.dev>
References: <286182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286182/commits/7b6676237d33b94ddc3fadb5a0a964a74aca4135
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-desktopitem/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index ccceb23256b6..0f81a3b103ef 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -32,6 +32,9 @@ lib.makeOverridable ({ name # The name of the desktop file
 # not supported until version 1.5, which is not supported by our desktop-file-utils as of 2022-02-23
 # , singleMainWindow ? null
 , extraConfig ? {} # Additional values to be added literally to the final item, e.g. vendor extensions
+# Make the parameters sent to writeTextFile easily overridable, e.g. allow the .desktop file to be 
+# marked as executable
+, fileSettings ? {}
 }:
 let
   # There are multiple places in the FDO spec that make "boolean" values actually tristate,
@@ -115,4 +118,4 @@ writeTextFile {
   destination = "/share/applications/${name}.desktop";
   text = builtins.concatStringsSep "\n" content;
   checkPhase = ''${buildPackages.desktop-file-utils}/bin/desktop-file-validate "$target"'';
-})
+} // fileSettings)
