From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sangyo_ttf: init at 20250205
Date: Fri, 23 May 2025 22:15:19 +0000
Message-ID: <410329.patch.1437112e2713@nixpkgs.nixlore.dev>
In-Reply-To: <410329@nixpkgs.nixlore.dev>
References: <410329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410329/commits/1437112e2713bfef9358b6b9efa95b246dfc6b84
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/sa/sangyo_ttf/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sa/sangyo_ttf/package.nix

diff --git a/pkgs/by-name/sa/sangyo_ttf/package.nix b/pkgs/by-name/sa/sangyo_ttf/package.nix
new file mode 100644
index 000000000000..399606bfa13c
--- /dev/null
+++ b/pkgs/by-name/sa/sangyo_ttf/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "sangyo_ttf";
+  version = "20250205";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://web.archive.org/web/20260302161632/https://dl.dafont.com/dl/?f=sangyo";
+    hash = "sha256-watoLEE0jtIdaOBJEmzpxbCsxFaq8j8hJ99XflhEsRg=";
+    extension = "zip";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = with lib; {
+    description = "Blocky Cyrillic font";
+    homepage = "https://ggbot.itch.io/sangyo-font";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ gigahawk ];
+  };
+}
