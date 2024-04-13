From: "fly" <merspieler@alwaysdata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atools: Init at 4.0.6
Date: Sat, 13 Apr 2024 22:18:43 +0000
Message-ID: <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
In-Reply-To: <303912@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912/commits/cc20f5549c897f18d23b7da35770093571466d47
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: fly <merspieler@alwaysdata.com>
---
 pkgs/by-name/at/atools/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/at/atools/package.nix

diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
new file mode 100644
index 000000000000..6c7831514fc0
--- /dev/null
+++ b/pkgs/by-name/at/atools/package.nix
@@ -0,0 +1,47 @@
+{ fetchFromGitHub
+, pkg-config
+, stdenv
+, lib
+# Package dependencies
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atools";
+  version = "4.0.6";
+
+  src = fetchFromGitHub {
+    owner = "albar965";
+    repo = "atools";
+    rev = "v${version}";
+    sha256 = "sha256-ieL7cGqXNmGMyTf8tXCSmwQFwyHyy8NwGJ+3Zg92nmM=";
+  };
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include
+    mv libatools.a $out
+    cp -r * $out/include/
+  '';
+
+  nativeBuildInputs = [
+    qt5.qmake
+    pkg-config
+    qt5.qttools
+  ];
+  buildInputs = [
+    qt5.qtwebengine
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/albar965/atools";
+    description = "A static library extending Qt for exception handling,
+a log4j like logging framework, Flight Simulator related utilities like BGL reader
+and more";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nayala ];
+  };
+}
