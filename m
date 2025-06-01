From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] kdePackages.sddm-theme-breeze: init
Date: Sun, 01 Jun 2025 10:45:39 +0000
Message-ID: <412905.patch.a99aeb4a1e84@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/a99aeb4a1e84747abf92ad8ea52cf6f7d313eebf
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                        |  1 +
 pkgs/kde/misc/sddm-theme-breeze/default.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/kde/misc/sddm-theme-breeze/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..62187c3f8863 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -90,6 +90,7 @@ let
         plasma-wayland-protocols = self.callPackage ./misc/plasma-wayland-protocols { };
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
+        sddm-theme-breeze = self.callPackage ./misc/sddm-theme-breeze { };
 
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
diff --git a/pkgs/kde/misc/sddm-theme-breeze/default.nix b/pkgs/kde/misc/sddm-theme-breeze/default.nix
new file mode 100644
index 000000000000..8d74dfc9aacb
--- /dev/null
+++ b/pkgs/kde/misc/sddm-theme-breeze/default.nix
@@ -0,0 +1,19 @@
+{
+  buildSddmThemePackage,
+  plasma-desktop,
+  plasma-workspace,
+}:
+buildSddmThemePackage {
+  pname = "sddm-theme-breeze";
+  inherit (plasma-desktop) version;
+
+  src = "${plasma-desktop}/share/sddm/themes/breeze";
+
+  sddmBuildInputs = [ plasma-workspace ];
+  configPath = "theme.conf";
+
+  meta = {
+    description = "Breeze theme for SDDM";
+    inherit (plasma-desktop.meta) homepage license teams;
+  };
+}
