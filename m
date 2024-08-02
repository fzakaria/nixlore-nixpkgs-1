From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux-wifi-hotspot: move to pkgs/by-name
Date: Fri, 02 Aug 2024 07:23:09 +0000
Message-ID: <331704.patch.8a1ea7ddd1ad@nixpkgs.nixlore.dev>
In-Reply-To: <331704@nixpkgs.nixlore.dev>
References: <331704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331704/commits/8a1ea7ddd1adc0ee6d61934945e6c6433bde8ec6
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/linux-wifi-hotspot/package.nix | 105 ++++++++++++++++++
 .../linux/linux-wifi-hotspot/default.nix      | 105 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 105 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/li/linux-wifi-hotspot/package.nix
 delete mode 100644 pkgs/os-specific/linux/linux-wifi-hotspot/default.nix

diff --git a/pkgs/by-name/li/linux-wifi-hotspot/package.nix b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
new file mode 100644
index 000000000000..0251dbaaf8ea
--- /dev/null
+++ b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  which,
+  pkg-config,
+  glib,
+  gtk3,
+  iw,
+  makeWrapper,
+  qrencode,
+  hostapd,
+  getopt,
+  dnsmasq,
+  iproute2,
+  flock,
+  iptables,
+  gawk,
+  coreutils,
+  gnugrep,
+  gnused,
+  kmod,
+  networkmanager,
+  procps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linux-wifi-hotspot";
+  version = "4.7.2";
+
+  src = fetchFromGitHub {
+    owner = "lakinduakash";
+    repo = "linux-wifi-hotspot";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-+WHYWQ4EyAt+Kq0LHEgC7Kk5HpIqThz6W3PIdW8Wojk=";
+  };
+
+  nativeBuildInputs = [
+    which
+    pkg-config
+    makeWrapper
+    qrencode
+    hostapd
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+  ];
+
+  outputs = [ "out" ];
+
+  postPatch = ''
+    substituteInPlace ./src/scripts/Makefile \
+      --replace "etc" "$out/etc"
+    substituteInPlace ./src/scripts/wihotspot \
+      --replace "/usr" "$out"
+    substituteInPlace ./src/desktop/wifihotspot.desktop \
+      --replace "/usr" "$out"
+    substituteInPlace ./src/scripts/policies/polkit.policy \
+      --replace "/usr" "$out"
+  '';
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/create_ap \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          dnsmasq
+          flock
+          gawk
+          getopt
+          gnugrep
+          gnused
+          hostapd
+          iproute2
+          iptables
+          iw
+          kmod
+          networkmanager
+          procps
+          which
+        ]
+      }
+
+    wrapProgram $out/bin/wihotspot-gui \
+      --prefix PATH : ${lib.makeBinPath [ iw ]} \
+      --prefix PATH : "${placeholder "out"}/bin"
+
+    wrapProgram $out/bin/wihotspot \
+      --prefix PATH : ${lib.makeBinPath [ iw ]} \
+      --prefix PATH : "${placeholder "out"}/bin"
+  '';
+
+  meta = with lib; {
+    description = "Feature-rich wifi hotspot creator for Linux which provides both GUI and command-line interface";
+    homepage = "https://github.com/lakinduakash/linux-wifi-hotspot";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ onny ];
+    platforms = platforms.unix;
+  };
+
+})
diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
deleted file mode 100644
index 0251dbaaf8ea..000000000000
--- a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  which,
-  pkg-config,
-  glib,
-  gtk3,
-  iw,
-  makeWrapper,
-  qrencode,
-  hostapd,
-  getopt,
-  dnsmasq,
-  iproute2,
-  flock,
-  iptables,
-  gawk,
-  coreutils,
-  gnugrep,
-  gnused,
-  kmod,
-  networkmanager,
-  procps,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "linux-wifi-hotspot";
-  version = "4.7.2";
-
-  src = fetchFromGitHub {
-    owner = "lakinduakash";
-    repo = "linux-wifi-hotspot";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+WHYWQ4EyAt+Kq0LHEgC7Kk5HpIqThz6W3PIdW8Wojk=";
-  };
-
-  nativeBuildInputs = [
-    which
-    pkg-config
-    makeWrapper
-    qrencode
-    hostapd
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-  ];
-
-  outputs = [ "out" ];
-
-  postPatch = ''
-    substituteInPlace ./src/scripts/Makefile \
-      --replace "etc" "$out/etc"
-    substituteInPlace ./src/scripts/wihotspot \
-      --replace "/usr" "$out"
-    substituteInPlace ./src/desktop/wifihotspot.desktop \
-      --replace "/usr" "$out"
-    substituteInPlace ./src/scripts/policies/polkit.policy \
-      --replace "/usr" "$out"
-  '';
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/create_ap \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          dnsmasq
-          flock
-          gawk
-          getopt
-          gnugrep
-          gnused
-          hostapd
-          iproute2
-          iptables
-          iw
-          kmod
-          networkmanager
-          procps
-          which
-        ]
-      }
-
-    wrapProgram $out/bin/wihotspot-gui \
-      --prefix PATH : ${lib.makeBinPath [ iw ]} \
-      --prefix PATH : "${placeholder "out"}/bin"
-
-    wrapProgram $out/bin/wihotspot \
-      --prefix PATH : ${lib.makeBinPath [ iw ]} \
-      --prefix PATH : "${placeholder "out"}/bin"
-  '';
-
-  meta = with lib; {
-    description = "Feature-rich wifi hotspot creator for Linux which provides both GUI and command-line interface";
-    homepage = "https://github.com/lakinduakash/linux-wifi-hotspot";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ onny ];
-    platforms = platforms.unix;
-  };
-
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a87b68828c0..d5e66a2b833b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26768,8 +26768,6 @@ with pkgs;
 
   linuxConsoleTools = callPackage ../os-specific/linux/consoletools { };
 
-  linux-wifi-hotspot = callPackage ../os-specific/linux/linux-wifi-hotspot { };
-
   linthesia = callPackage ../games/linthesia/default.nix { };
 
   libreelec-dvb-firmware = callPackage ../os-specific/linux/firmware/libreelec-dvb-firmware { };
