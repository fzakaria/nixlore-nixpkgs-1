From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 12:54:33 +0000
Message-ID: <282329.patch.8211ecb6471b@nixpkgs.nixlore.dev>
In-Reply-To: <282329@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329/commits/8211ecb6471b2ec12c02eee73254272c39757f05
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liba2i/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/liba2i/package.nix

diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
new file mode 100644
index 000000000000..d3afe0a936d9
--- /dev/null
+++ b/pkgs/by-name/li/liba2i/package.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, fetchgit
+, lib
+, pkgconf
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liba2i";
+  version = "0.6";
+
+  src = fetchgit {
+    url = "git://www.alejandro-colomar.es/src/alx/alx/lib/liba2i.git";
+    rev = "0.6";
+    hash = "sha256-JrD1lU8LISeUSksncByQVnPY3IAdeknThewfork8Ma8=";
+  };
+
+  postPatch = ''
+    substituteInPlace GNUmakefile \
+      --replace-fail 'SHELL       := /usr/bin/env' "" \
+      --replace-fail ".SHELLFLAGS := -S '\$(BASH) -Eeuo pipefail -c'" ""
+    substituteInPlace share/mk/build/{lib-shared,lib-static,obj-as,obj-cc,obj-cpp,obj-pch}.mk \
+      --replace-fail 'g 0 1 2 s 3 fast' ""
+  '';
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "DISTVERSION=${finalAttrs.version}"
+    "MAJOR_VERSION=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    pkgconf
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    description = "Library to parse numbers from strings";
+    homepage = "https://www.alejandro-colomar.es/src/alx/alx/liba2i.git/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.linux;
+  };
+})
