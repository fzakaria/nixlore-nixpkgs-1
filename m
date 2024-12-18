From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-hoot: init at 0.5.0
Date: Wed, 18 Dec 2024 09:35:30 +0000
Message-ID: <366103.patch.0fec56e5229d@nixpkgs.nixlore.dev>
In-Reply-To: <366103@nixpkgs.nixlore.dev>
References: <366103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366103/commits/0fec56e5229dc15a999c53555b01c8f854f13363
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guile-hoot: format

Apply suggestions from code review

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/gu/guile-hoot/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-hoot/package.nix

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
new file mode 100644
index 000000000000..42f8f06a7b18
--- /dev/null
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  guile,
+  pkg-config,
+  texinfo,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-hoot";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    owner = "spritely";
+    repo = "guile-hoot";
+    rev = "v${version}";
+    hash = "sha256-n8u0xK2qDLGySxiYWH882/tkL8ggu3hivHn3qdDO9eI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+  strictDeps = true;
+
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  configureFlags = [
+    "--with-guile-site-dir=$(out)/${guile.siteDir}"
+    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
+  ];
+
+  meta = {
+    description = "Scheme to WebAssembly compiler backend for GNU Guile and a general purpose WASM toolchain";
+    homepage = "https://gitlab.com/spritely/guile-hoot";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jinser ];
+    platforms = lib.platforms.unix;
+  };
+}
