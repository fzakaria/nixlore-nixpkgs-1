From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] Add ansi cheatsheet
Date: Fri, 13 Dec 2024 17:37:30 +0000
Message-ID: <364975.patch.0155c289b3cb@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/0155c289b3cb83545a623de21490469ddc8e64c6
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ansi escape code cheatsheet
---
 pkgs/by-name/an/ansi-cheatsheet/package.nix | 34 +++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/an/ansi-cheatsheet/package.nix

diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
new file mode 100644
index 000000000000..6b4fb15f250e
--- /dev/null
+++ b/pkgs/by-name/an/ansi-cheatsheet/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  zig,
+}:
+stdenv.mkDerivation {
+  pname = "ansi";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "ansi";
+    rev = "6b6d3b991706247af90f3f72c67238144f77a928";
+    hash = "sha256-/JRG5qZlEOUJ/R37bl8x8okwlVLjlXUcSg7VMkulY0M=";
+  };
+  buildInputs = [zig];
+  buildPhase = ''
+    export LIBRARY_PATH=/usr/lib
+    export DYLD_LIBRARY_PATH=/usr/lib
+    cacheDir=$(mktemp -d)
+    zig build --global-cache-dir $cacheDir
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp zig-out/bin/ansi $out/bin
+  '';
+  meta = with lib; {
+    description = "A cheatsheet for ansi escape codes";
+    homepage = "https://github.com/NewDawn0/ansi";
+    license = licenses.mit;
+    maintainers = [NewDawn0];
+    platforms = platforms.all;
+  };
+}
