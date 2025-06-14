From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add native dialog
Date: Sat, 14 Jun 2025 05:41:25 +0000
Message-ID: <416597.patch.7ca64ba3dd68@nixpkgs.nixlore.dev>
In-Reply-To: <416597@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597/commits/7ca64ba3dd68fb99830bc0ab548f2a84c017fd96
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/fix_native_dialog.patch | 13 +++++++++++++
 pkgs/by-name/ca/calibre/package.nix             |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ca/calibre/fix_native_dialog.patch

diff --git a/pkgs/by-name/ca/calibre/fix_native_dialog.patch b/pkgs/by-name/ca/calibre/fix_native_dialog.patch
new file mode 100644
index 000000000000..71993e052d91
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/fix_native_dialog.patch
@@ -0,0 +1,13 @@
+diff --git a/src/calibre/gui2/__init__.py b/src/calibre/gui2/__init__.py
+index 8b78c6f8cc..19118dd0ce 100644
+--- a/src/calibre/gui2/__init__.py
++++ b/src/calibre/gui2/__init__.py
+@@ -969,7 +969,7 @@ def file_icon_provider():
+     from calibre.gui2.win_file_dialogs import is_ok as has_windows_file_dialog_helper
+     has_windows_file_dialog_helper = has_windows_file_dialog_helper()
+ has_linux_file_dialog_helper = False
+-if not iswindows and not ismacos and 'CALIBRE_NO_NATIVE_FILEDIALOGS' not in os.environ and getattr(sys, 'frozen', False):
++if not iswindows and not ismacos and 'CALIBRE_NO_NATIVE_FILEDIALOGS' not in os.environ:
+     has_linux_file_dialog_helper = check_for_linux_native_dialogs()
+
+ if has_windows_file_dialog_helper:
diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 52c1d0061ed8..7d6083019b92 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://raw.githubusercontent.com/debian-calibre/calibre/debian/${finalAttrs.version}+ds-1/debian/patches/hardening/0007-Hardening-Qt-code.patch";
       hash = "sha256-V/ZUTH0l4QSfM0dHrgLGdJjF/CCQ0S/fnCP/ZKD563U=";
     })
+    ./fix_native_dialog.patch
   ] ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
   prePatch = ''
