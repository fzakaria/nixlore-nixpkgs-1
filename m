From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilp: init at 1.18
Date: Thu, 28 Nov 2024 20:23:19 +0000
Message-ID: <359950.patch.1508c6ea4555@nixpkgs.nixlore.dev>
In-Reply-To: <359950@nixpkgs.nixlore.dev>
References: <359950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359950/commits/1508c6ea45554bc049606a80e7b2d7f83303d940
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilp/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ti/tilp/package.nix

diff --git a/pkgs/by-name/ti/tilp/package.nix b/pkgs/by-name/ti/tilp/package.nix
new file mode 100644
index 000000000000..58049dc6e07d
--- /dev/null
+++ b/pkgs/by-name/ti/tilp/package.nix
@@ -0,0 +1,44 @@
+{
+  libticonv,
+  libtifiles2,
+  libticables2,
+  libticalcs2,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gtk2,
+  intltool,
+  pkg-config,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tilp";
+  version = "1.18";
+  src = fetchFromGitHub {
+    owner = "debrouxl";
+    repo = "tilp_and_gfm";
+    rev = "9fb0fab9e91b5d5a43a1d907197734264b68fc6d";
+    hash = "sha256-/XkxEfWzJiOkM5aoenp/GQSkkNg9qoXkFtcj/nenFEw=";
+  };
+  sourceRoot = finalAttrs.src.name + "/tilp/trunk/";
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+  ];
+  buildInputs = [
+    libticonv
+    libtifiles2
+    libticables2
+    libticalcs2
+    gtk2
+  ];
+  meta = {
+    description = "TILP is a program allowing a computer to communicate with TI graphing calculators";
+    homepage = "http://lpg.ticalc.org/prj_tilp";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "tilp";
+    maintainers = with lib.maintainers; [ clevor ];
+    platforms = lib.platforms.unix;
+  };
+})
