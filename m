From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speechd: use socket activation
Date: Sun, 19 Jan 2025 12:48:04 +0000
Message-ID: <375043.patch.089fa2b54207@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043/commits/089fa2b542070b376aab208a9f63e60c6bf82842
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/accessibility/speechd.nix |  7 +++----
 pkgs/by-name/sp/speechd/fix-paths.patch          | 10 ++++++++++
 pkgs/by-name/sp/speechd/package.nix              |  5 +++++
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
index 165be86346cc..ff98c363fc29 100644
--- a/nixos/modules/services/accessibility/speechd.nix
+++ b/nixos/modules/services/accessibility/speechd.nix
@@ -7,7 +7,6 @@
 let
   cfg = config.services.speechd;
   inherit (lib)
-    getExe
     mkEnableOption
     mkIf
     mkPackageOption
@@ -21,12 +20,12 @@ in
     package = mkPackageOption pkgs "speechd" { };
   };
 
-  # FIXME: speechd 0.12 (or whatever the next version is)
-  # will support socket activation, so switch to that once it's out.
   config = mkIf cfg.enable {
     environment = {
       systemPackages = [ cfg.package ];
-      sessionVariables.SPEECHD_CMD = getExe cfg.package;
     };
+    systemd.packages = [ cfg.package ];
+    # have to set `wantedBy` since `systemd.packages` ignores `[Install]`
+    systemd.user.sockets.speech-dispatcher.wantedBy = [ "sockets.target" ];
   };
 }
diff --git a/pkgs/by-name/sp/speechd/fix-paths.patch b/pkgs/by-name/sp/speechd/fix-paths.patch
index 7509c1842ba8..c9a4a92f1142 100644
--- a/pkgs/by-name/sp/speechd/fix-paths.patch
+++ b/pkgs/by-name/sp/speechd/fix-paths.patch
@@ -1,3 +1,13 @@
+diff --git a/speech-dispatcher.service.in b/speech-dispatcher.service.in
+index 6280f2d9..edf6024c 100644
+--- a/speech-dispatcher.service.in
++++ b/speech-dispatcher.service.in
+@@ -20,4 +20,4 @@ Requires=speech-dispatcher.socket
+ [Service]
+ Type=simple
+ ExecStart=@bindir@/speech-dispatcher -s -t 0
+-ExecReload=/bin/kill -HUP $MAINPID
++ExecReload=@utillinux@/bin/kill -HUP $MAINPID
 diff --git a/speech-dispatcherd.service.in b/speech-dispatcherd.service.in
 index ab14b99d..12521b1b 100644
 --- a/speech-dispatcherd.service.in
diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 90e700f2d77f..b4725c27ba3a 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -9,6 +9,7 @@
   itstool,
   libtool,
   texinfo,
+  systemdMinimal,
   util-linux,
   autoreconfHook,
   glib,
@@ -79,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
       libpulseaudio
       python
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      systemdMinimal # libsystemd
+    ]
     ++ lib.optionals withAlsa [
       alsa-lib
     ]
@@ -103,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Audio method falls back from left to right.
       "--with-default-audio-method=\"libao,pulse,alsa,oss\""
       "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+      "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
     ]
     ++ lib.optionals withPulse [
       "--with-pulse"
