From: "Artur Manuel" <balkenix@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-material-gtk-theme: init at 0-unstable-2024-08-09
Date: Thu, 05 Dec 2024 22:07:40 +0000
Message-ID: <362216.patch.f7ad3137441e@nixpkgs.nixlore.dev>
In-Reply-To: <362216@nixpkgs.nixlore.dev>
References: <362216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362216/commits/f7ad3137441e3da0d3cc4fa23893b28a0c20cef7
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/gruvbox-material-gtk-theme/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
new file mode 100644
index 000000000000..1b76dc8743a2
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk-engine-murrine,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "gruvbox-material-gtk-theme";
+  version = "0-unstable-2024-08-09";
+
+  src = fetchFromGitHub {
+    owner = "TheGreatMcPain";
+    repo = "gruvbox-material-gtk";
+    rev = "808959bcfe8b9409b49a7f92052198f0882ae8bc";
+    hash = "sha256-NHjE/HI/BJyjrRfoH9gOKIU8HsUIBPV9vyvuW12D01M=";
+  };
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/"{themes,icons}
+    for i in "icons" "themes"; do
+      cp -a "$i/"* "$out/share/$i"
+    done
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GTK Theme based off of the Gruvbox Material colour palette";
+    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadaluzia ];
+    platforms = lib.platforms.unix;
+  };
+}
