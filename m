From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gif_load: init at unstable-2019-01-06
Date: Tue, 28 Nov 2023 15:49:03 +0000
Message-ID: <270673.patch.c386912d00ce@nixpkgs.nixlore.dev>
In-Reply-To: <270673@nixpkgs.nixlore.dev>
References: <270673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270673/commits/c386912d00ce49931fa50a11f2e7215cc224d3c4
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gif_load/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/gif_load/package.nix

diff --git a/pkgs/by-name/gi/gif_load/package.nix b/pkgs/by-name/gi/gif_load/package.nix
new file mode 100644
index 000000000000..36bb6fdaf1c8
--- /dev/null
+++ b/pkgs/by-name/gi/gif_load/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gif_load";
+  version = "unstable-2019-01-06";
+
+  src = fetchFromGitHub {
+    owner = "hidefromkgb";
+    repo = "gif_load";
+    rev = "74b674de2704bc1b20fc3bf482a5ee3e774b67c5";
+    hash = "sha256-MpfwXLqQhnv1XTu84ei5NjNnSZfbKAx3tOCfTJce7tI=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/include/${finalAttrs.pname}
+    cp gif_load.h $out/include/${finalAttrs.pname}
+  '';
+
+  meta = with lib; {
+    description = "A slim, fast and header-only GIF loader written in C";
+    homepage = "https://github.com/hidefromkgb/gif_load.git";
+    maintainers = with maintainers; [ matthewcroughan ];
+    platforms = platforms.all;
+  };
+})
