From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zcool-qingke-huangyou: init at 1.000
Date: Thu, 03 Jul 2025 08:28:09 +0000
Message-ID: <422006.patch.c0452d2836e0@nixpkgs.nixlore.dev>
In-Reply-To: <422006@nixpkgs.nixlore.dev>
References: <422006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422006/commits/c0452d2836e047710465dec47996a7210bc5806f
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../zc/zcool-qingke-huangyou/package.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/zc/zcool-qingke-huangyou/package.nix

diff --git a/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
new file mode 100644
index 000000000000..54f2bb03e63f
--- /dev/null
+++ b/pkgs/by-name/zc/zcool-qingke-huangyou/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zcool-qingke-huangyou";
+  version = "1.000";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "zcool-qingke-huangyou";
+    rev = "c9dac424b0a9f47d3b113cff4a4922f632d82c94";
+    hash = "sha256-xIIDP8gCtwNtY6AReeuLZSbnDXczS5ycObP3EKxk+hU=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Futuristic stiff geometric font";
+    homepage = "https://fonts.google.com/specimen/ZCOOL+QingKe+HuangYou";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gigahawk ];
+  };
+})
