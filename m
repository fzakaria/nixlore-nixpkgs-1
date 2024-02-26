From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winegui: init at 2.4.2
Date: Mon, 26 Feb 2024 19:57:46 +0000
Message-ID: <291649.patch.547981dbfef3@nixpkgs.nixlore.dev>
In-Reply-To: <291649@nixpkgs.nixlore.dev>
References: <291649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291649/commits/547981dbfef328b6717209c0e29155237719027e
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winegui/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/wi/winegui/package.nix

diff --git a/pkgs/by-name/wi/winegui/package.nix b/pkgs/by-name/wi/winegui/package.nix
new file mode 100644
index 000000000000..422cbaebebe5
--- /dev/null
+++ b/pkgs/by-name/wi/winegui/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv
+, fetchFromGitHub
+, pkg-config
+, cppcheck
+, clang-tools
+, graphviz
+, doxygen
+, ninja
+, libjson
+, gtk3
+, cmake
+, gtkmm3
+, cabextract
+, wine
+, p7zip
+, wget
+, unzip
+}:
+stdenv.mkDerivation rec {
+
+  pname = "WineGUI";
+  version = "2.4.2";
+  src = fetchFromGitHub {
+    owner = "winegui";
+    repo = "WineGUI";
+    rev = "v${version}";
+    hash  ="sha256-7ykcIWR4Nd2F5wgPc1UE9DlysvdhN9zuFLCffNZy+w8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    ninja
+    libjson
+    gtk3
+    cmake
+    gtkmm3
+    cabextract
+    wine
+    p7zip
+    wget
+    unzip
+  ];
+
+  buildInputs = [
+    doxygen
+    graphviz
+    clang-tools
+    cppcheck
+  ];
+
+
+}
