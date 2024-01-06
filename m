From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-sddm: init at 0-unstable-2023-12-05
Date: Sat, 06 Jan 2024 10:37:14 +0000
Message-ID: <279136.patch.09186050a864@nixpkgs.nixlore.dev>
In-Reply-To: <279136@nixpkgs.nixlore.dev>
References: <279136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279136/commits/09186050a864010f24c6a8fd06e807d4bd175fe0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ca/catppuccin-sddm/package.nix

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
new file mode 100644
index 000000000000..275466198646
--- /dev/null
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, libsForQt5
+, flavors ? [ "latte" "frappe" "macchiato" "mocha" ]
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "catppuccin-sddm";
+  version = "0-unstable-2023-12-05";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "sddm";
+    rev = "95bfcba80a3b0cb5d9a6fad422a28f11a5064991";
+    hash = "sha256-Jf4xfgJEzLM7WiVsERVkj5k80Fhh1edUl6zsSBbQi6Y=";
+  };
+
+  # From https://github.com/catppuccin/sddm/blob/95bfcba80a3b0cb5d9a6fad422a28f11a5064991/README.md
+  # qtquickcontrols2 is already included with SDDM
+  propagatedUserEnvPkgs = with libsForQt5; [ qtgraphicaleffects qtsvg ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/sddm/themes/"
+    cp -r ${lib.concatMapStringsSep " " (flavor: "src/catppuccin-${flavor}") flavors} "$out/share/sddm/themes/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for SDDM";
+    homepage = "https://github.com/catppuccin/sddm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    platforms = lib.platforms.linux;
+  };
+}
