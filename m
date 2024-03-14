From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-japanese: init at 0-unstable-2023-08-02
Date: Thu, 14 Mar 2024 10:50:50 +0000
Message-ID: <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
In-Reply-To: <295849@nixpkgs.nixlore.dev>
References: <295849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295849/commits/40a4559adbfedd3fc906881a5ea7c2debbe50241
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/by-name/ri/rime-japanese/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ri/rime-japanese/package.nix

diff --git a/pkgs/by-name/ri/rime-japanese/package.nix b/pkgs/by-name/ri/rime-japanese/package.nix
new file mode 100644
index 000000000000..92c4db33eb95
--- /dev/null
+++ b/pkgs/by-name/ri/rime-japanese/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "rime-japanese";
+  version = "0-unstable-2023-08-02";
+
+  src = fetchFromGitHub {
+    owner = "gkovacs";
+    repo = "rime-japanese";
+    rev = "4c1e65135459175136f380e90ba52acb40fdfb2d";
+    hash = "sha256-/mIIyCu8V95ArKo/vIS3qAiD8InUmk8fAF/wejxRxGw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D japanese.*.yaml -t $out/share/rime-data/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Layout for typing in Japanese with RIME";
+    homepage = "https://github.com/gkovacs/rime-japanese";
+
+    # Awaiting upstream response (gkovacs/rime-japanese#6)
+    # Packages are assumed unfree unless explicitly indicated otherwise
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = lib.platforms.all;
+  };
+}
