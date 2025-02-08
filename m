From: "CaliOn2" <K.T.Kraft@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Addition of the zconway program
Date: Sat, 08 Feb 2025 13:36:47 +0000
Message-ID: <380367.patch.d00dfefc4c87@nixpkgs.nixlore.dev>
In-Reply-To: <380367@nixpkgs.nixlore.dev>
References: <380367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380367/commits/d00dfefc4c87a25ebd6adbb2fa840572122d44a7
X-GitHub-Login: CaliOn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zconway: a terminal conways game of life written in zig
---
 pkgs/by-name/zc/zconway/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zc/zconway/package.nix

diff --git a/pkgs/by-name/zc/zconway/package.nix b/pkgs/by-name/zc/zconway/package.nix
new file mode 100644
index 000000000000..fe5d87740fae
--- /dev/null
+++ b/pkgs/by-name/zc/zconway/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  zig,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zconway";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "CaliOn2";
+    repo = pname;
+    rev = "6d54221b8ef2e5ba14dabc619908ca3b784ccdc5";
+    sha256 = "sha256-vlvyfHdSc3BV8m70ozGZLskFwtbYCd02GucYsbDTNdo=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  zigBuildFlags = [ "--release=fast" ];
+
+  dontUseZigCheck = true;
+
+  #installPhase = ''
+  #  cp -r zig-out/bin $out/
+  #'';
+
+  meta = with lib; {
+    description = "zConway is a Terminal Conway's game of life simulator written in zig";
+    homepage = "https://github.com/github-owner/${pname}";
+    license = licenses.agpl3Plus;
+    platforms = platforms.unix;
+  };
+}
