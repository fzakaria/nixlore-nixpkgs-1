From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] firewalld: fix networkmanager integration
Date: Thu, 13 Mar 2025 06:08:11 +0000
Message-ID: <389437.patch.27d754aac6df@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/27d754aac6dff811c2a01562a65a5380250ef40f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 468d63e0db95..7fab2ce7beb6 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -12,10 +12,12 @@
   intltool,
   ipset,
   iptables,
+  kdePackages,
   kmod,
   libnotify,
   libxml2,
   libxslt,
+  networkmanager,
   networkmanagerapplet,
   pkg-config,
   python3,
@@ -56,7 +58,7 @@ stdenv.mkDerivation rec {
   postPatch =
     ''
       substituteInPlace src/firewall/config/__init__.py.in \
-        --replace "/usr/share" "$out/share"
+        --replace-fail /usr "$out"
 
       for file in config/firewall-{applet,config}.desktop.in; do
         substituteInPlace $file \
@@ -65,7 +67,8 @@ stdenv.mkDerivation rec {
     ''
     + lib.optionalString withGui ''
       substituteInPlace src/firewall-applet.in \
-        --replace "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
+        --replace-fail "/usr/bin/systemsettings" "${kdePackages.systemsettings}/bin/systemsettings" \
+        --replace-fail "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
     '';
 
   nativeBuildInputs = [
@@ -94,6 +97,7 @@ stdenv.mkDerivation rec {
       ipset
       iptables
       kmod
+      networkmanager
       pythonPath
       sysctl
     ]
