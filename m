From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ropebwt2: init at 0-unstable-2021-02-01
Date: Sun, 19 May 2024 21:54:19 +0000
Message-ID: <312995.patch.81bfbe3d828a@nixpkgs.nixlore.dev>
In-Reply-To: <312995@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995/commits/81bfbe3d828a3e0a71a10562c4ec6516cdd5607d
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiddit dependency. GCC use is hardcoded in Makefile so CC is overridden
to use clang on other platforms.
---
 pkgs/by-name/ro/ropebwt2/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ro/ropebwt2/package.nix

diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
new file mode 100644
index 000000000000..c83512b71912
--- /dev/null
+++ b/pkgs/by-name/ro/ropebwt2/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zlib,
+}:
+stdenv.mkDerivation {
+  name = "ropebwt2";
+  version = "0-unstable-2021-02-01";
+  src = fetchFromGitHub {
+    owner = "lh3";
+    repo = "ropebwt2";
+    rev = "bd8dbd3db2e9e3cff74acc2907c0742c9ebbf033";
+    hash = "sha256-R/VvbprwcfXF2TBZOYmc1MU3AzCcXFfWCHoYYumXtI8=";
+  };
+  buildInputs = [ zlib ];
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ropebwt2 -t $out/bin
+    runHook postInstall
+  '';
+  meta = {
+    homepage = "https://github.com/lh3/ropebwt2";
+    description = "Incremental construction of FM-index for DNA sequences";
+    mainProgram = "ropebwwith lib; t2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ apraga ];
+    platforms = lib.platforms.unix;
+  };
+}
