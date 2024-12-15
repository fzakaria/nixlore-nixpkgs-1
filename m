From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprprop: init at 0.1-unstable-2024-12-01
Date: Sun, 15 Dec 2024 03:44:26 +0000
Message-ID: <365293.patch.1dc5f7d6b69b@nixpkgs.nixlore.dev>
In-Reply-To: <365293@nixpkgs.nixlore.dev>
References: <365293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365293/commits/1dc5f7d6b69bc3f2ec39b92e4bbe8d78b4cb80d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprprop/package.nix | 71 ++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprprop/package.nix

diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
new file mode 100644
index 000000000000..f50e592506f6
--- /dev/null
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenvNoCC,
+  bash,
+  copyDesktopItems,
+  coreutils,
+  fetchFromGitHub,
+  jq,
+  makeDesktopItem,
+  makeWrapper,
+  nix-update-script,
+  scdoc,
+  slurp,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hyprprop";
+  version = "0.1-unstable-2024-12-01";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "contrib";
+    rev = "d7c55140f1785b8d9fef351f1cd2a4c9e1eaa466";
+    hash = "sha256-sp14z0mrqrtmouz1+bU4Jh8/0xi+xwQHF2l7mhGSSVU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/hyprprop";
+
+  buildInputs = [
+    bash
+    scdoc
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/hyprprop --prefix PATH ':' \
+      "${
+        lib.makeBinPath [
+          coreutils
+          slurp
+          jq
+        ]
+      }"
+  '';
+
+  desktopItems =
+    let
+      desktopItem = makeDesktopItem {
+        name = "hyprprop";
+        exec = "hyprprop";
+        desktopName = "Hyprprop";
+        terminal = true;
+        startupNotify = false;
+      };
+    in
+    [ desktopItem ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  meta = {
+    description = "An xprop replacement for Hyprland";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    mainProgram = "hyprprop";
+  };
+})
