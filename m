From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghostty: add wrapper for command line args
Date: Thu, 20 Feb 2025 12:53:59 +0000
Message-ID: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
In-Reply-To: <383645@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645/commits/24f9932d295aa8255d9765a4c59a33832ac0f13a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostty/package.nix

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
new file mode 100644
index 000000000000..e943f3499f5f
--- /dev/null
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  writeShellApplication,
+  ghostty-unwrapped,
+  settings ? { },
+}:
+
+let
+  mkFlag =
+    with lib;
+    k: v:
+    if isString v then
+      "--${k}=\"${v}\""
+    else if isList v && all isString v then
+      concatMapStringsSep " " (v: "--${k}=\"${v}\"") v
+    else
+      throw "Ghostty settings value must be string or list of strings: ${v}";
+in
+if settings == { } then
+  ghostty-unwrapped
+else
+  writeShellApplication {
+    name = "ghostty";
+
+    derivationArgs = {
+      inherit (ghostty-unwrapped) pname version meta;
+    };
+
+    text = ''
+      options=( ${lib.concatStringsSep " " (lib.mapAttrsToList mkFlag settings)} )
+      if [[ $# -gt 0 && "$1" == "+"* ]]; then
+        ${lib.getExe ghostty-unwrapped} "$@"
+      else
+        ${lib.getExe ghostty-unwrapped} "''${options[@]}" "$@"
+      fi
+    '';
+  }
