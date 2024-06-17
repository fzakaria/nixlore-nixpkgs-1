From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.open-bar: init at unstable-2024-06-17
Date: Mon, 17 Jun 2024 22:38:37 +0000
Message-ID: <320626.patch.85a1f6807b23@nixpkgs.nixlore.dev>
In-Reply-To: <320626@nixpkgs.nixlore.dev>
References: <320626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320626/commits/85a1f6807b23fcd5b91fe26eee483f05d4dfee26
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 .../gnome/extensions/openbar/default.nix      | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/openbar/default.nix

diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 376a4a09bad8..a412237b57e2 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -8,6 +8,7 @@
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
   "no-title-bar@jonaspoehler.de" = callPackage ./no-title-bar { };
+  "openbar@neuromorph" = callPackage ./openbar { };
   "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
   "pop-shell@system76.com" = callPackage ./pop-shell { };
   "sound-output-device-chooser@kgshank.net" = callPackage ./sound-output-device-chooser { };
diff --git a/pkgs/desktops/gnome/extensions/openbar/default.nix b/pkgs/desktops/gnome/extensions/openbar/default.nix
new file mode 100644
index 000000000000..058c0f3da0b7
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/openbar/default.nix
@@ -0,0 +1,33 @@
+{ fetchFromGitHub, lib, stdenv, unstableGitUpdater }:
+
+stdenv.mkDerivation rec {
+  pname = "openbar";
+  version = "unstable-2024-06-17";
+
+  src = fetchFromGitHub {
+    owner = "neuromorph";
+    repo = "openbar";
+    rev = "efb86d5734d1a86f40d4ca7a18f4c0313f8d5743";
+    hash = "sha256-q9RzzCtU5whY//Nq7d7iUNYaHaXJGhDgAA+glclOG2I=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/gnome-shell/extensions/openbar@neuromorph"
+    cp -a . "$out/share/gnome-shell/extensions/openbar@neuromorph"
+    runHook postInstall
+  '';
+
+  passthru = {
+    extensionUuid = "openbar@neuromorph";
+    extensionPortalSlug = "open-bar";
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "A GNOME Shell extension for customizing Gnome Top Bar / Top Panel, menus and more.";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ heywoodlh ];
+    homepage = "https://github.com/neuromorph/openbar";
+  };
+}
