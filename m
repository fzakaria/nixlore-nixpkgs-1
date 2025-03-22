From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-syntax-highlight: init at unstable-2025-10-13
Date: Sat, 22 Mar 2025 00:01:06 +0000
Message-ID: <391979.patch.c006881ffd3f@nixpkgs.nixlore.dev>
In-Reply-To: <391979@nixpkgs.nixlore.dev>
References: <391979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391979/commits/c006881ffd3f5ba1b1d3e22c45fc1296f31f4525
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gu/guile-syntax-highlight/package.nix     | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-syntax-highlight/package.nix

diff --git a/pkgs/by-name/gu/guile-syntax-highlight/package.nix b/pkgs/by-name/gu/guile-syntax-highlight/package.nix
new file mode 100644
index 000000000000..e9816cedfbc3
--- /dev/null
+++ b/pkgs/by-name/gu/guile-syntax-highlight/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  guile,
+  pkg-config,
+  texinfo,
+}:
+stdenv.mkDerivation {
+  pname = "guile-syntax-highlight";
+  version = "unstable-2025-10-13";
+
+  src = fetchgit {
+    url = "https://git.dthompson.us/guile-syntax-highlight.git";
+    rev = "ce45e68b20d0e64d546f22d066f8ffe537e474f4";
+    hash = "sha256-bJyoR/9CrLay38abhXSWmMMACpxUoCQvpulv7/nFmeU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    guile
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = {
+    homepage = "https://dthompson.us/projects/guile-syntax-highlight.html";
+    description = "General purpose syntax highlighting for Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ abbe ];
+    platforms = guile.meta.platforms;
+  };
+}
