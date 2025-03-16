From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ztools: init at 7/3.1
Date: Sun, 16 Mar 2025 16:01:26 +0000
Message-ID: <390419.patch.2a3b95357c0f@nixpkgs.nixlore.dev>
In-Reply-To: <390419@nixpkgs.nixlore.dev>
References: <390419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390419/commits/2a3b95357c0f3a38727085cbdabcc75ae4eb5682
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zt/ztools/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/zt/ztools/package.nix

diff --git a/pkgs/by-name/zt/ztools/package.nix b/pkgs/by-name/zt/ztools/package.nix
new file mode 100644
index 000000000000..52477e2c9874
--- /dev/null
+++ b/pkgs/by-name/zt/ztools/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unixtools,
+  groff,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ztools";
+  version = "7/3.1";
+
+  src = fetchurl {
+    url = "http://mirror.ifarchive.org/if-archive/infocom/tools/ztools/ztools731.tar.gz";
+    hash = "sha256-vlQX0/fCAr88KJwMnYUSROFOg9tfVK5Hz58AUDuhNXg=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    groff
+    unixtools.col
+  ];
+
+  # compiler flags as defaults have changed
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin/
+    cp {check,infodump,pix2gif,txd} $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "An essential set of Z-machine tools for interpreter authors, experienced Inform programmers, and Z-code hackers.";
+    homepage = "http://inform-fiction.org/zmachine/ztools.html";
+    license = lib.licenses.cc-by-sa-40;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.haylin ];
+    mainProgram = "txd";
+  };
+})
