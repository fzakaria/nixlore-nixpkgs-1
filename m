From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] btrfs-auto-snapshot: remove with statements
Date: Fri, 16 Aug 2024 21:29:25 +0000
Message-ID: <335232.patch.9996e83d771c@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/9996e83d771c5ffb2bf4e02898c969ec3ff4f6f7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bt/btrfs-auto-snapshot/package.nix        | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
index 7392a0c5809d..7cd30f563bc4 100644
--- a/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
+++ b/pkgs/by-name/bt/btrfs-auto-snapshot/package.nix
@@ -32,19 +32,17 @@ stdenv.mkDerivation rec {
     install -Dm755 btrfs-auto-snapshot $out/bin/btrfs-auto-snapshot
   '';
 
-  wrapperPath =
-    with lib;
-    makeBinPath (
-      [
-        coreutils
-        getopt
-        gnugrep
-        gnused
-        gawk
-        btrfs-progs
-      ]
-      ++ optional syslogSupport util-linux
-    );
+  wrapperPath = lib.makeBinPath (
+    [
+      coreutils
+      getopt
+      gnugrep
+      gnused
+      gawk
+      btrfs-progs
+    ]
+    ++ lib.optional syslogSupport util-linux
+  );
 
   postFixup = ''
     wrapProgram $out/bin/btrfs-auto-snapshot \
