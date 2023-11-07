From: "ProminentRetail" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] event-calendar: init at unstable-2023-04-20
Date: Tue, 07 Nov 2023 12:39:42 +0000
Message-ID: <266052.patch.21b479b0e8eb@nixpkgs.nixlore.dev>
In-Reply-To: <266052@nixpkgs.nixlore.dev>
References: <266052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266052/commits/21b479b0e8eba8d733c56a1c74bdc1d362d6a55e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ev/event-calendar/install-event-calendar  | 25 ++++++
 pkgs/by-name/ev/event-calendar/package.nix    | 80 +++++++++++++++++++
 .../event-calendar/uninstall-event-calendar   |  3 +
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ev/event-calendar/install-event-calendar
 create mode 100644 pkgs/by-name/ev/event-calendar/package.nix
 create mode 100644 pkgs/by-name/ev/event-calendar/uninstall-event-calendar

diff --git a/pkgs/by-name/ev/event-calendar/install-event-calendar b/pkgs/by-name/ev/event-calendar/install-event-calendar
new file mode 100644
index 000000000000..596baeab29cc
--- /dev/null
+++ b/pkgs/by-name/ev/event-calendar/install-event-calendar
@@ -0,0 +1,25 @@
+#!/usr/bin/env bash
+
+namespace=`kreadconfig5 --file PACKAGE_DIR/metadata.desktop --group "Desktop Entry" --key X-KDE-PluginInfo-Name`
+version_file=$HOME/.local/share/plasma/plasmoids/$namespace/nix-version
+
+kpackagetool5 -t Plasma/Applet -s $namespace &> /dev/null
+
+# Update and relaunch if already installed but nix-version does not match; otherwise, install.
+if [ $? == 0 ] ; then
+	version="_"
+
+	if [ -f $version_file ] ; then
+		version=`cat $version_file`
+	fi
+
+	if [ $version != VERSION ]; then
+		kpackagetool5 -t Plasma/Applet -u PACKAGE_DIR
+		echo VERSION > $version_file
+		kquitapp5 plasmashell
+		nohup kstart5 plasmashell &>/dev/null &
+	fi
+else
+	kpackagetool5 -t Plasma/Applet -i PACKAGE_DIR
+	echo VERSION > $version_file
+fi
diff --git a/pkgs/by-name/ev/event-calendar/package.nix b/pkgs/by-name/ev/event-calendar/package.nix
new file mode 100644
index 000000000000..c0d5e0a7c39c
--- /dev/null
+++ b/pkgs/by-name/ev/event-calendar/package.nix
@@ -0,0 +1,80 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gnused
+, makeWrapper
+, libsForQt5
+, python3
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "event-calendar";
+  version = "unstable-2023-04-20";
+
+  # Pulling from fork with Google Calendar fix until it gets fixed in main repo
+  # https://github.com/Zren/plasma-applet-eventcalendar/issues/352
+  src = fetchFromGitHub {
+    owner = "gaganpreet";
+    repo = "plasma-applet-eventcalendar";
+    rev = "bdad0b77657550759e76553f79b837aac8edc5a7";
+    hash = "sha256-kAMsG/22KailV1r++h9lTIF9F+eixho42AyxmPfWVGc=";
+  };
+
+  nativeBuildInputs = [
+    gnused
+    makeWrapper
+  ];
+
+  installerDeps = with libsForQt5; [
+    kde-cli-tools
+    kconfig
+    kpackage
+  ];
+
+  uninstallerDeps = with libsForQt5; [ kpackage ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    echo ${ lib.strings.escapeShellArg ( builtins.readFile ./install-event-calendar ) } > install-event-calendar
+    substituteInPlace install-event-calendar \
+      --replace PACKAGE_DIR $out/share/event-calendar \
+      --replace VERSION ${finalAttrs.version}
+    chmod +x install-event-calendar
+
+    echo ${ lib.strings.escapeShellArg ( builtins.readFile ./uninstall-event-calendar ) } > uninstall-event-calendar
+    substituteInPlace uninstall-event-calendar --replace PACKAGE_DIR $out/share/event-calendar
+    chmod +x uninstall-event-calendar
+
+    substituteInPlace package/contents/scripts/notification.py \
+      --replace /usr/bin/python3 ${python3}/bin/python3
+    substituteInPlace package/contents/scripts/konsolekalendar.py \
+      --replace /bin/python3 ${python3}/bin/python3
+    find package/contents/ui -type f -exec sed -i 's#python3#${python3}/bin/python3#g' {} +
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r package $out/share/event-calendar
+    mkdir $out/bin
+    cp install-event-calendar uninstall-event-calendar $out/bin
+    wrapProgram $out/bin/install-event-calendar --prefix PATH : ${ lib.makeBinPath finalAttrs.installerDeps }
+    wrapProgram $out/bin/uninstall-event-calendar --prefix PATH : ${ lib.makeBinPath finalAttrs.uninstallerDeps }
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Plasmoid for a calendar and agenda with weather that syncs to Google Calendar";
+    homepage = "https://store.kde.org/p/998901/";
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ prominentretail ];
+    platforms = platforms.linux;
+    mainProgram = "install-event-calendar";
+  };
+})
diff --git a/pkgs/by-name/ev/event-calendar/uninstall-event-calendar b/pkgs/by-name/ev/event-calendar/uninstall-event-calendar
new file mode 100644
index 000000000000..e9c12c99de4f
--- /dev/null
+++ b/pkgs/by-name/ev/event-calendar/uninstall-event-calendar
@@ -0,0 +1,3 @@
+#!/usr/bin/env bash
+
+kpackagetool5 -t Plasma/Applet -r PACKAGE_DIR
