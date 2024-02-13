From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] landrop: init at 0.4.0
Date: Tue, 13 Feb 2024 14:50:47 +0000
Message-ID: <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
In-Reply-To: <288578@nixpkgs.nixlore.dev>
References: <288578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288578/commits/0d90f70d3b53b620957f483109e037d6298122ab
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/landrop/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/la/landrop/package.nix

diff --git a/pkgs/by-name/la/landrop/package.nix b/pkgs/by-name/la/landrop/package.nix
new file mode 100644
index 000000000000..69e5b48ea84e
--- /dev/null
+++ b/pkgs/by-name/la/landrop/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  libsodium,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "landrop";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "LANDrop";
+    repo = "LANDrop";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-IwtphjMSa0e2mO5C4zHId48SUpT99sXziZzApnSmvrU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/LANDrop";
+
+  postPatch = ''
+    substituteInPlace LANDrop.pro \
+        --replace-fail '$$(PREFIX)' '$$PREFIX'
+  '';
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtwayland
+    libsodium
+  ];
+
+  meta = {
+    changelog = "https://github.com/LANDrop/LANDrop/releases/tag/v${finalAttrs.version}";
+    description = "Utility for transferring files to other devices on the same local network";
+    homepage = "https://landrop.app";
+    license = with lib.licenses; [
+      bsd3
+      cc-by-nc-nd-40 # icon
+    ];
+    mainProgram = "landrop";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.all;
+  };
+})
