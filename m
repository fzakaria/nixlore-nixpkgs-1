From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yetris: init at 2.1.0
Date: Sat, 08 Mar 2025 23:29:31 +0000
Message-ID: <388319.patch.b80332114414@nixpkgs.nixlore.dev>
In-Reply-To: <388319@nixpkgs.nixlore.dev>
References: <388319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388319/commits/b8033211441477c8324c7de6ac50df29b8e07447
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ye/yetris/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ye/yetris/package.nix

diff --git a/pkgs/by-name/ye/yetris/package.nix b/pkgs/by-name/ye/yetris/package.nix
new file mode 100644
index 000000000000..f0e6f5f16e5c
--- /dev/null
+++ b/pkgs/by-name/ye/yetris/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yetris";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "alexdantas";
+    repo = "yetris";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jhVircWMn+ZXoaX925O41ylpxmZxV9XAmIaANMWD6H4=";
+  };
+
+  buildInputs = [
+    ncurses
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "BINDIR=$(EXEC_PREFIX)/bin"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Customizable Tetris(tm) for the terminal";
+    homepage = "https://alexdantas.github.io/yetris/";
+    downloadPage = "https://github.com/alexdantas/yetris";
+    changelog = "https://github.com/alexdantas/yetris/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    mainProgram = "yetris";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
