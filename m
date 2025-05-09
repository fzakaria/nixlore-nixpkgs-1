From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: add withSystemd option
Date: Fri, 09 May 2025 14:09:21 +0000
Message-ID: <405594.patch.64e7cfb3232d@nixpkgs.nixlore.dev>
In-Reply-To: <405594@nixpkgs.nixlore.dev>
References: <405594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405594/commits/64e7cfb3232d17f16a1bd5b51785a4e90594576e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/wireplumber.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index d3f60a42cf7e..f57cf27297a9 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -16,6 +16,7 @@
   # runtime deps
   glib,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   lua5_4,
   pipewire,
   # options
@@ -68,17 +69,17 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    systemd
     lua5_4
     pipewire
-  ];
+  ] ++ lib.optional withSystemd systemd;
 
   mesonFlags = [
     (lib.mesonBool "system-lua" true)
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "doc" enableDocs)
     (lib.mesonEnable "introspection" enableGI)
-    (lib.mesonBool "systemd-system-service" true)
+    (lib.mesonEnable "systemd" withSystemd)
+    (lib.mesonBool "systemd-system-service" withSystemd)
     (lib.mesonOption "systemd-system-unit-dir" "${placeholder "out"}/lib/systemd/system")
     (lib.mesonOption "sysconfdir" "/etc")
   ];
