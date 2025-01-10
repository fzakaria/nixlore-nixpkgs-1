From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syzkaller: init at 0-unstable-2024-01-09
Date: Fri, 10 Jan 2025 14:44:14 +0000
Message-ID: <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
In-Reply-To: <372671@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671/commits/32b0c77a7e67ae0d5fc9a6741089e8075a496780
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syzkaller/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/sy/syzkaller/package.nix

diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
new file mode 100644
index 000000000000..a2f1d4fdd272
--- /dev/null
+++ b/pkgs/by-name/sy/syzkaller/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  go,
+  ncurses,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "syzkaller";
+  version = "0-unstable-2024-01-09";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "syzkaller";
+    rev = "67d7ec0a69193b2acbb8cdb5109d5505a9128ac5";
+    hash = "sha256-hXYyomTPR7T2zJi49xylQdEXALYV6IbNXdHZo/JHqz8=";
+  };
+
+  nativeBuildInputs = [
+    go
+    ncurses
+  ];
+
+  postPatch =
+    let
+      commitDate = lib.concatStringsSep "" (
+        builtins.tail (lib.splitString "-" (lib.removePrefix "0-" finalAttrs.version))
+      );
+      dateString = "${commitDate}-133700"; # commit date + dummy time
+    in
+    ''
+      substituteInPlace Makefile \
+        --replace-fail '$(shell git rev-parse HEAD)' '${finalAttrs.src.rev}' \
+        --replace-fail '$(shell git diff --shortstat)' "" \
+        --replace-fail '$(shell git log -n 1 --format="%cd" --date=format:%Y%m%d-%H%M%S)' '${dateString}' \
+        --replace-fail './bin' "$out/bin"
+    '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p $out/bin
+
+    export GOCACHE=$TMPDIR/go-cache
+    export GOPATH="$TMPDIR/go"
+
+    runHook postConfigure
+  '';
+
+  dontInstall = true;
+
+  meta = {
+    description = "Unsupervised, coverage-guided kernel fuzzer";
+    homepage = "https://github.com/google/syzkaller";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.msanft ];
+    platforms = lib.platforms.linux;
+    mainProgram = "syz-manager";
+  };
+})
