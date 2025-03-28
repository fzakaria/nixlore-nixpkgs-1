From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dbus: enable launchd on darwin
Date: Fri, 28 Mar 2025 01:00:01 +0000
Message-ID: <393877.patch.81f6fa8edba2@nixpkgs.nixlore.dev>
In-Reply-To: <393877@nixpkgs.nixlore.dev>
References: <393877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393877/commits/81f6fa8edba2c1271b77d587f4fc3513d7277a6e
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows D-Bus to be used through launchd on Darwin systems (note
that very few packages use dbus on Darwin).

Like XQuartz, consumers of this package are required to use
`launchctl` to actually load the launch agent themselves.

Upstream only provides a launch configuration for the session bus,
although another could be created for the system bus.
---
 pkgs/development/libraries/dbus/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 7170dd4dcdbd..977a26c691af 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation rec {
         --replace 'DBUS_BINDIR "/dbus-launch"' "\"$lib/bin/dbus-launch\""
       substituteInPlace ./tools/dbus-launch.c \
         --replace 'DBUS_DAEMONDIR"/dbus-daemon"' '"/run/current-system/sw/bin/dbus-daemon"'
+
+      substituteInPlace ./configure.ac \
+        --replace-fail 'AC_PATH_PROG([LAUNCHCTL], [launchctl])' 'LAUNCHCTL=/bin/launchctl'
+      substituteInPlace ./bus/org.freedesktop.dbus-session.plist.in \
+        --replace-fail '--session' '--config-file=${placeholder "out"}/share/dbus-1/session.conf'
     '';
 
   outputs = [
@@ -107,6 +112,10 @@ stdenv.mkDerivation rec {
       "--enable-apparmor"
       "--enable-libaudit"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--enable-launchd"
+      "--with-launchd-agent-dir=${placeholder "out"}/etc/launchd"
+    ]
     ++ lib.optionals enableSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];
 
   NIX_CFLAGS_LINK = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--as-needed";
