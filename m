From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-edit: init at 0-unstable-2024-09-03
Date: Sun, 01 Sep 2024 09:40:45 +0000
Message-ID: <338767.patch.c14367b66eba@nixpkgs.nixlore.dev>
In-Reply-To: <338767@nixpkgs.nixlore.dev>
References: <338767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338767/commits/c14367b66ebae18a203192549bbbf0abaa191844
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-edit/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/c-/c-edit/package.nix

diff --git a/pkgs/by-name/c-/c-edit/package.nix b/pkgs/by-name/c-/c-edit/package.nix
new file mode 100644
index 000000000000..50b3f45f3e3a
--- /dev/null
+++ b/pkgs/by-name/c-/c-edit/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "c-edit";
+  version = "0-unstable-2024-09-03";
+
+  src = fetchFromGitHub {
+    owner = "velorek1";
+    repo = "C-edit";
+    rev = "cef44ae31ec4ee3495bd2b3f1d3a72c8b7d4164f";
+    hash = "sha256-PwHndY2hhTBb0GdFt2MgIBkC4eK2MUJc9xUnV7l67OM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ./cedit -t $out/bin
+    ln -s $out/bin/cedit $out/bin/c-edit
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Text editor in the style of the MSDOS EDIT, without using ncurses";
+    homepage = "https://github.com/velorek1/c-edit";
+    license = lib.licenses.mit;
+    mainProgram = "cedit";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})
