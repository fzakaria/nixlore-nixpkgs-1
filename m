From: "dretyuiop" <chewch03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twilight-kde: init at 0-unstable-2023-03-10
Date: Tue, 10 Sep 2024 01:40:12 +0000
Message-ID: <340903.patch.fa07dd2e8164@nixpkgs.nixlore.dev>
In-Reply-To: <340903@nixpkgs.nixlore.dev>
References: <340903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340903/commits/fa07dd2e816473d370237b59d7bbb61ee5b7dce7
X-GitHub-Login: dretyuiop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twilight-kde/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/tw/twilight-kde/package.nix

diff --git a/pkgs/by-name/tw/twilight-kde/package.nix b/pkgs/by-name/tw/twilight-kde/package.nix
new file mode 100644
index 000000000000..5e459103451f
--- /dev/null
+++ b/pkgs/by-name/tw/twilight-kde/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "twilight-kde";
+  version = "0-unstable-2023-03-10";
+
+  src = fetchFromGitHub {
+    owner = "yeyushengfan258";
+    repo = "Twilight-kde";
+    rev = "a5fc50a040693a53472d83d2d47e964d2cf2bcd3";
+    hash = "sha256-b9//jWOD9TPOBPIDl/66j6wsWvo82h6wsee0JoQcBD0=";
+  };
+
+  postPatch = ''
+    patchShebangs install.sh
+
+    substituteInPlace install.sh \
+      --replace '$HOME/.local' $out \
+      --replace '$HOME/.config' $out/share
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    bash ./install.sh
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Light, clean theme for KDE Plasma desktop";
+    homepage = "https://github.com/yeyushengfan258/Twilight-kde";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dretyuiop ];
+  };
+}
