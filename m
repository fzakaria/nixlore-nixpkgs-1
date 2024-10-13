From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] objfw: init at 1.1.7
Date: Sun, 13 Oct 2024 21:56:46 +0000
Message-ID: <348363.patch.4108348b2261@nixpkgs.nixlore.dev>
In-Reply-To: <348363@nixpkgs.nixlore.dev>
References: <348363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348363/commits/4108348b2261e3ce3341eed0f1660d75e37a91c4
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 +++++
 pkgs/by-name/ob/objfw/package.nix | 45 +++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ob/objfw/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 723f7611268b..db4119f6f6ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20357,6 +20357,12 @@
     githubId = 94006354;
     name = "steamwalker";
   };
+  steeleduncan = {
+    email = "steeleduncan@hotmail.com";
+    github = "steeleduncan";
+    githubId = 866573;
+    name = "Duncan Steele";
+  };
   steell = {
     email = "steve@steellworks.com";
     github = "Steell";
diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
new file mode 100644
index 000000000000..949403ac7c6e
--- /dev/null
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -0,0 +1,45 @@
+{
+  autoconf,
+  autogen,
+  automake,
+  clang,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "objfw";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "ObjFW";
+    repo = "ObjFW";
+    rev = "f33bd5b5dec1c30ba0a1f0d8ad8fbfa15a6ef3ff";
+    hash = "sha256-0ylG/2ZSO3b8zdh6W9QJH5OJW9V344CCik1DduV5mhI=";
+  };
+
+  nativeBuildInputs = [
+    clang
+    automake
+    autogen
+    autoconf
+  ];
+
+  buildPhase = ''
+    ./autogen.sh
+    ./configure --prefix=$out --without-tls
+    make
+  '';
+
+  doCheck = true;
+  checkPhase = "make check";
+  installPhase = "make install";
+  meta = with lib; {
+    description = "A portable framework for the Objective-C language";
+    homepage = "https://github.com/ObjFW/ObjFW";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.steeleduncan ];
+    platforms = platforms.linux;
+  };
+})
