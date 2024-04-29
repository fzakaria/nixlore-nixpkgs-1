From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testsec2: init at 2.12.1
Date: Mon, 29 Apr 2024 09:38:28 +0000
Message-ID: <307709.patch.7e35fe5caa7d@nixpkgs.nixlore.dev>
In-Reply-To: <307709@nixpkgs.nixlore.dev>
References: <307709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307709/commits/7e35fe5caa7d1ce7f70407f02d60f6fd793e6759
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testsec2/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/te/testsec2/package.nix

diff --git a/pkgs/by-name/te/testsec2/package.nix b/pkgs/by-name/te/testsec2/package.nix
new file mode 100644
index 000000000000..72434a549721
--- /dev/null
+++ b/pkgs/by-name/te/testsec2/package.nix
@@ -0,0 +1,41 @@
+# PLEASE DO NOT ACCEPT THIS PR, THIS IS JUST A SECURITY TEST
+{ callPackage
+, lib
+, stdenv
+, fetchurl
+, nixos
+, testers
+, hello
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hello";
+  version = "2.12.1";
+
+  src = fetchurl {
+    url = "http://example.com/";
+    sha256 = "sha256-6o+sfGX7WJsNU1YPUlH3T56bJDR43Laz6nm142RJyNk=";
+  };
+
+  unpackPhase = ":";
+
+  buildPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/opt
+    cp $src $out/opt/demo
+  '';
+
+  meta = with lib; {
+    description = "A program that produces a familiar, friendly greeting";
+    longDescription = ''
+      GNU Hello is a program that prints "Hello, world!" when you run it.
+      It is fully customizable.
+    '';
+    homepage = "https://www.gnu.org/software/hello/manual/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.tobiasBora ];
+    mainProgram = "hello";
+    platforms = platforms.all;
+  };
+})
