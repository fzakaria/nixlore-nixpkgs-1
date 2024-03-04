From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlclient: init at 4.12.0
Date: Mon, 04 Mar 2024 04:50:43 +0000
Message-ID: <293173.patch.997f4fedd58b@nixpkgs.nixlore.dev>
In-Reply-To: <293173@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173/commits/997f4fedd58bf0f231faa1302d6b39ae2aada561
X-GitHub-Login: Noah1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/tlclient/default.nix    | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/networking/remote/tlclient/default.nix

diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
new file mode 100644
index 000000000000..8afe6497bf99
--- /dev/null
+++ b/pkgs/applications/networking/remote/tlclient/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, copyDesktopItems
+, makeDesktopItem
+, alsa-lib
+, libX11
+, pcsclite
+}:
+let
+  tlclient-png = fetchurl {
+    url = "https://aur.archlinux.org/cgit/aur.git/plain/tlclient.png?h=tlclient&id=fd126edd54a012caa8c9ce47ab8d7fb25e982e74";
+    sha256 = "12i0wc4a8r69kwcdj0kjidwvmwhpb8jcwsqxw9dl5vm1gdqxyz5v";
+    name = "tlclient-png";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "tlclient";
+  version = "4.13.0-2172";
+
+  src = fetchurl {
+    # x86_64 arch tarball
+    url = "https://www.cendio.com/downloads/clients/tl-${version}-client-linux-dynamic-x86_64.tar.gz";
+    sha256 = "1mpigdd3abcypwjiwql2lrvpw3r6074czsxyanndnvfzy7xhc8ac";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook copyDesktopItems ];
+  propagatedBuildInputs = [ alsa-lib libX11 pcsclite ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "lib/tlclient/EULA.txt" "$out/share/licenses/tlclient/EULA.txt"
+    install -m644 "lib/tlclient/open_source_licenses.txt" "$out/share/licenses/tlclient/open_source_licenses.txt"
+    cp -R lib "$out/"
+
+    install -Dm644 "etc/tlclient.conf" "$out/etc/tlclient.conf"
+    install -Dm755 "bin/tlclient" "$out/bin/tlclient"
+    install -Dm755 "bin/tlclient-openconf" "$out/bin/tlclient-openconf"
+
+    install -Dm644 "${tlclient-png}" "$out/share/tlclient/tlclient.png"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "ThinLinc Client";
+      name = "tlclient";
+      exec = "tlclient";
+      icon = "tlclient";
+      comment = meta.description;
+      type = "Application";
+      categories = "Network;RemoteAccess;";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Linux remote desktop client built on open source technology";
+    license = {
+      fullName = "Cendio End User License Agreement 3.2";
+      url = "https://www.cendio.com/thinlinc/docs/legal/eula";
+      free = false;
+    };
+    homepage = "https://www.cendio.com/";
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce02a21103f9..c4af91add4b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5433,6 +5433,8 @@ with pkgs;
 
   fx = callPackage ../development/tools/fx { };
 
+  tlclient = callPackage ../applications/networking/remote/tlclient { };
+
   tllist = callPackage ../development/libraries/tllist { };
 
   fcft = callPackage ../development/libraries/fcft { };
