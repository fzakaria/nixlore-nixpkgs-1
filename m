From: "Luna Perego" <husky@husky.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.guillotine: package manually
Date: Thu, 27 Jun 2024 07:56:02 +0000
Message-ID: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
In-Reply-To: <322835@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835/commits/b6ae22c2417f5b62ecea2dc299352d9527e1de2c
X-GitHub-Login: huskyistaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/guillotine/default.nix   | 55 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/guillotine/default.nix

diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
new file mode 100644
index 000000000000..947317b1fe93
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/guillotine/default.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  glib,
+}:
+# We package this manually because upstream stopped updating the package to
+# extensions.gnome.org. See:
+# https://gitlab.com/ente76/guillotine/-/issues/17
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-shell-extension-guillotine";
+  version = "24";
+
+  src = fetchFromGitLab {
+    owner = "ente76";
+    repo = "guillotine";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-eNhK3h9luPGXHR3lPkfu/mUN9+ixma64rbCk0cjF4Fc=";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  passthru = {
+    extensionUuid = "guillotine@fopdoodle.net";
+    extensionPortalSlug = "guillotine";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    rm schemas/gschemas.compiled
+    glib-compile-schemas schemas
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/gnome-shell/extensions/guillotine@fopdoodle.net
+    cp -R schemas "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    cp default.json $out/share/gnome-shell/extensions/guillotine@fopdoodle.net
+    cp extension.js "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    cp guillotine-symbolic.svg "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    cp LICENSE "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    cp metadata.json "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    cp README.md "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A gnome extension designed for efficiently carrying out executions of commands from a customizable menu";
+    homepage = "https://gitlab.com/ente76/guillotine/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ husky ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index fa5d72cb1c49..b1b6e0695b2f 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -6,6 +6,7 @@
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
+  "guillotine@fopdoodle.net" = callPackage ./guillotine { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
   "no-title-bar@jonaspoehler.de" = callPackage ./no-title-bar { };
   "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
