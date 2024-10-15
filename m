From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: remove unneeded dbus-run-session for tests
Date: Tue, 15 Oct 2024 19:18:10 +0000
Message-ID: <348862.patch.d9ce15a36330@nixpkgs.nixlore.dev>
In-Reply-To: <348862@nixpkgs.nixlore.dev>
References: <348862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348862/commits/d9ce15a363306688d7d088bde06a45bb9d706d18
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to no longer be needed. Still run in a subshell to avoid
polluting `HOME` to the rest of the build.
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index c57f7d47d56e..6531632cc1bd 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -2,7 +2,6 @@
 , buildNpmPackage
 , cargo
 , copyDesktopItems
-, dbus
 , electron_32
 , fetchFromGitHub
 , glib
@@ -135,7 +134,6 @@ in buildNpmPackage rec {
   doCheck = true;
 
   nativeCheckInputs = [
-    dbus
     (gnome-keyring.override { useWrappedDaemon = false; })
   ];
 
@@ -148,14 +146,9 @@ in buildNpmPackage rec {
 
     (
       cd ${cargoRoot}
-      export HOME=$(mktemp -d)
-      export cargoCheckType=release
-      for function in $(declare -F | awk '{print $3}'); do
-        export -f "$function"
-      done
-      dbus-run-session \
-        --config-file=${dbus}/share/dbus-1/session.conf \
-        -- bash -e -c cargoCheckHook
+      HOME=$(mktemp -d)
+      cargoCheckType=release
+      cargoCheckHook
     )
 
     runHook postCheck
