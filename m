From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: add `enableSystemd` option
Date: Thu, 30 May 2024 09:40:43 +0000
Message-ID: <315847.patch.93517038743f@nixpkgs.nixlore.dev>
In-Reply-To: <315847@nixpkgs.nixlore.dev>
References: <315847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315847/commits/93517038743f963a50427705c05a12b3e5d03465
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting this `false` causes the `libwireplumber-module-logind.so` module
to not be built or shipped. audio devices which are ordinarily provided
by logind (e.g. those under /dev/snd/) are no longer visible unless the
user adds themselves to the `audio` group.

best combined with `pipewire.override { inherit enableSystemd; }`
---
 pkgs/development/libraries/pipewire/wireplumber.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index 2e2ef053a119..4424204a87ac 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -20,6 +20,7 @@
 # options
 , enableDocs ? true
 , enableGI ? true
+, enableSystemd ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -54,9 +55,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    systemd
     lua5_4
     pipewire
+  ] ++ lib.optionals enableSystemd [
+    systemd
   ];
 
   mesonFlags = [
@@ -64,8 +66,10 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "doc" enableDocs)
     (lib.mesonEnable "introspection" enableGI)
-    (lib.mesonBool "systemd-system-service" true)
+    (lib.mesonEnable "systemd" enableSystemd)
+    (lib.mesonBool "systemd-system-service" enableSystemd)
     (lib.mesonOption "systemd-system-unit-dir" "${placeholder "out"}/lib/systemd/system")
+    (lib.mesonBool "systemd-user-service" enableSystemd)
     (lib.mesonOption "sysconfdir" "/etc")
   ];
 
