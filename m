From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-folder2channel: init add nix-folder2channel script to make the nixpkgs into a channel in developing nix packages.
Date: Sun, 30 Jun 2024 14:19:03 +0000
Message-ID: <323596.patch.520d3061c781@nixpkgs.nixlore.dev>
In-Reply-To: <323596@nixpkgs.nixlore.dev>
References: <323596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323596/commits/520d3061c781644ae9ba89fa1ea638f37750f376
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nix-folder2channel/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-folder2channel/package.nix

diff --git a/pkgs/by-name/ni/nix-folder2channel/package.nix b/pkgs/by-name/ni/nix-folder2channel/package.nix
new file mode 100644
index 000000000000..f490a68f73ad
--- /dev/null
+++ b/pkgs/by-name/ni/nix-folder2channel/package.nix
@@ -0,0 +1,31 @@
+{ stdenv, writeScriptBin, buildEnv, git, busybox }:
+let
+  nix-folder2channel-script = writeScriptBin "nix-folder2channel" ''
+    #!${stdenv.shell}
+    if ! [ -f flake.nix ]; then
+      echo Please run at root of nixpkgs
+      exit 1
+    fi
+
+    HASH=$(nix-build nixos/release.nix -A channel --arg nixpkgs  '{ outPath = ./. ; revCount = "'$(${git}/bin/git rev-list HEAD | ${busybox}/bin/wc -l)'"; shortRev = "'$(${git}/bin/git rev-parse --short HEAD)'"; }' | ${busybox}/bin/awk -F'/' '{print $4}')
+    TARBAL_NAME=`echo $HASH | ${busybox}/bin/sed -e 's/.*-//'`
+
+    nix-channel --remove nixos
+    nix-channel --add file:///nix/store/$HASH/tarballs/nixos-$TARBAL_NAME.tar.xz nixos
+    nix-channel --update
+
+    echo "nix-channel change to current folder"
+    nix-channel --list
+  '';
+
+in {
+  nix-folder2channel = buildEnv {
+    name = "nix-folder2channel";
+    paths = [ nix-folder2channel-script ];
+    meta = with stdenv.lib; {
+      description = "Help developers set nixos channel from source code";
+      maintainers = with maintainers; [ yanganto SuperSandro2000 ];
+      platforms = platforms.unix;
+    };
+  };
+}
