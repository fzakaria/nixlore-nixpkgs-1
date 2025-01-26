From: "Abhishek Singh" <abhisheksingh0x558@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.elpaca: init at 0-unstable-2025-01-25
Date: Sun, 26 Jan 2025 16:03:45 +0000
Message-ID: <377021.patch.51d8894fbc3d@nixpkgs.nixlore.dev>
In-Reply-To: <377021@nixpkgs.nixlore.dev>
References: <377021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377021/commits/51d8894fbc3dffe5f3e271f72a25a9c64a32c922
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 ++
 .../manual-packages/elpaca/default.nix        | 30 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index ecb597cfc973..c50981930182 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -15,6 +15,8 @@ lib.packagesFromDirectoryRecursive {
     inherit (pkgs) codeium;
   };
 
+  elpaca = callPackage ./manual-packages/elpaca { inherit (pkgs) git; };
+
   lsp-bridge = callPackage ./manual-packages/lsp-bridge {
     inherit (pkgs)
       basedpyright
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
new file mode 100644
index 000000000000..caf2d4a2c8bc
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -0,0 +1,30 @@
+{
+  melpaBuild,
+  fetchFromGitHub,
+  git,
+  unstableGitUpdater,
+  lib,
+}:
+
+melpaBuild {
+  pname = "elpaca";
+  version = "0-unstable-2025-01-25";
+
+  src = fetchFromGitHub {
+    owner = "progfolio";
+    repo = "elpaca";
+    rev = "db2fd7258ff69fe2d100888cb8d92cf3bf94d465";
+    hash = "sha256-SseY0iU3D3cloKZy6xPp8QT0H1Cu2uGiiVG6rXq/UHg=";
+  };
+
+  nativeBuildInputs = [ git ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/progfolio/elpaca";
+    description = "Elisp package manager";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ abhisheksingh0x558 ];
+  };
+}
