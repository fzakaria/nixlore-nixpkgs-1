From: "tesnos6921" <7860497+tesnos6921@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] init i3ipc-gjs at 0.1.2
Date: Fri, 22 Mar 2024 16:27:16 +0000
Message-ID: <298106.patch.10cc1b95f0c0@nixpkgs.nixlore.dev>
In-Reply-To: <298106@nixpkgs.nixlore.dev>
References: <298106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298106/commits/10cc1b95f0c06cdc7b6aefda0151872346104008
X-GitHub-Login: tesnos6921
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3ipc-gjs/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/i3/i3ipc-gjs/package.nix

diff --git a/pkgs/by-name/i3/i3ipc-gjs/package.nix b/pkgs/by-name/i3/i3ipc-gjs/package.nix
new file mode 100644
index 000000000000..da90af08cee7
--- /dev/null
+++ b/pkgs/by-name/i3/i3ipc-gjs/package.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, autoreconfHook
+, gjs
+, i3ipc-glib
+, pkg-config
+, which
+}:
+stdenv.mkDerivation rec {
+  pname = "i3ipc-gjs";
+  version = "0.1.2";
+
+  meta = with lib; {
+    description = "An improved JavaScript library to control i3wm";
+    homepage = "https://github.com/acrisci/i3ipc-gjs";
+    maintainers = with maintainers; [tesnos6921];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gjs
+    pkg-config
+    which
+  ];
+
+  buildInputs = [
+    gjs
+    i3ipc-glib
+  ];
+
+  src = fetchFromGitHub {
+    owner = "acrisci";
+    repo = "i3ipc-gjs";
+    rev = "v${version}";
+    sha256 = "sha256-x5XMS3md3V2ytBgtQ6pXRynNF6PqL+GjQwPJYUl54UY=";
+  };
+
+  configureFlags = [
+    (lib.withFeatureAs true "gjs-overrides-dir" "$(out)/usr/share/gjs-1.0/overrides")
+  ];
+}
