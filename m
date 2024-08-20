From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] synthesia: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:43:23 +0000
Message-ID: <336172.patch.77484085f630@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/77484085f630101804bb04e6e17cff1ebafb602b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synthesia/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sy/synthesia/package.nix b/pkgs/by-name/sy/synthesia/package.nix
index 44c48bb59b03..78c82dd010dd 100644
--- a/pkgs/by-name/sy/synthesia/package.nix
+++ b/pkgs/by-name/sy/synthesia/package.nix
@@ -20,11 +20,11 @@ stdenvNoCC.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
+      name = "synthesia";
       desktopName = "Synthesia";
       comment = meta.description;
-      exec = pname;
-      icon = pname;
+      exec = "synthesia";
+      icon = "synthesia";
       categories = [ "Game" "Audio" ];
       startupWMClass = "synthesia.exe";
     })
@@ -47,11 +47,11 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    cat <<'EOF' > $out/bin/${pname}
+    cat <<'EOF' > $out/bin/synthesia
     #!${runtimeShell}
     export PATH=${wineWowPackages.stable}/bin:$PATH
     export WINEARCH=win64
-    export WINEPREFIX="''${SYNTHESIA_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/${pname}"}/wine"
+    export WINEPREFIX="''${SYNTHESIA_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/synthesia"}/wine"
     export WINEDLLOVERRIDES="mscoree=" # disable mono
     if [ ! -d "$WINEPREFIX" ] ; then
       mkdir -p "$WINEPREFIX"
@@ -59,8 +59,8 @@ stdenvNoCC.mkDerivation rec {
     fi
     wine "$WINEPREFIX/drive_c/Program Files (x86)/Synthesia/Synthesia.exe"
     EOF
-    chmod +x $out/bin/${pname}
-    install -Dm644 ${icon} $out/share/icons/hicolor/48x48/apps/${pname}.png
+    chmod +x $out/bin/synthesia
+    install -Dm644 ${icon} $out/share/icons/hicolor/48x48/apps/synthesia.png
     runHook postInstall
   '';
 
