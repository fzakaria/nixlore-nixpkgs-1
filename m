From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzip: register for unpackPhase
Date: Fri, 06 Jun 2025 23:30:57 +0000
Message-ID: <414611.patch.1bc191762c59@nixpkgs.nixlore.dev>
In-Reply-To: <414611@nixpkgs.nixlore.dev>
References: <414611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414611/commits/1bc191762c593a9ff50f4b423daa9f3d26689d36
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/tools/compression/gzip/default.nix   |  2 ++
 pkgs/tools/compression/gzip/setup-hook.sh | 14 ++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/tools/compression/gzip/setup-hook.sh

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 866ce808d4f3..b665cee69d6a 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
         --add-flags "\''${GZIP_NO_TIMESTAMPS:+-n}"
     '';
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     homepage = "https://www.gnu.org/software/gzip/";
     description = "GNU zip compression program";
diff --git a/pkgs/tools/compression/gzip/setup-hook.sh b/pkgs/tools/compression/gzip/setup-hook.sh
new file mode 100644
index 000000000000..b86b1e9a0faf
--- /dev/null
+++ b/pkgs/tools/compression/gzip/setup-hook.sh
@@ -0,0 +1,14 @@
+# shellcheck shell=bash
+
+# If strictDeps is unset or our host offset belongs to a native platform,
+# we assume that we can run gzip and register with unpackCmdHooks; otherwise,
+# return because we cannot assume gzip can run on this platform.
+[[ -z ${strictDeps-} ]] || (( hostOffset < 0 )) || return 0
+
+# Unpacks a GZIP file to the current directory. The file name is the same as the archive,
+# but without the ".gz" extension. The original file is not deleted.
+_tryUngzip() {
+  [[ "$1" = *.gz ]] && gzip --keep --decompress --stdout "$1" > "$(basename "$1" .gz)"
+}
+
+unpackCmdHooks+=(_tryUngzip)
