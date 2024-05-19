From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] libepubgen: init at 0.1.1
Date: Sun, 19 May 2024 22:11:08 +0000
Message-ID: <312998.patch.c387b6338f33@nixpkgs.nixlore.dev>
In-Reply-To: <312998@nixpkgs.nixlore.dev>
References: <312998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312998/commits/c387b6338f332a781bf0b9ab622b5bad4d4db0f4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libepubgen/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/libepubgen/package.nix

diff --git a/pkgs/by-name/li/libepubgen/package.nix b/pkgs/by-name/li/libepubgen/package.nix
new file mode 100644
index 000000000000..906642f14029
--- /dev/null
+++ b/pkgs/by-name/li/libepubgen/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchgit
+, autoreconfHook
+, pkg-config
+, boost
+, cppunit
+, librevenge
+, libxml2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libepubgen";
+  version = "0.1.1";
+
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/libepubgen/code";
+    rev = "libepubgen-${version}";
+    hash = "sha256-wPpU8Sfhx9GIgDmT/otT5yV4iQKm9QPZqgSBTfFcbbg=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    cppunit
+    librevenge
+    libxml2
+  ];
+
+  meta = with lib; {
+    description = "An EPUB generator for librevenge";
+    homepage = "https://sourceforge.net/projects/libepubgen/";
+    license = licenses.mpl20;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
