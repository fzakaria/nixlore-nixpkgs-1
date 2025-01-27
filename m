From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steam-unwrapped: force overwriting the bootstrap file
Date: Mon, 27 Jan 2025 08:16:09 +0000
Message-ID: <377239.patch.2984b9fc1abd@nixpkgs.nixlore.dev>
In-Reply-To: <377239@nixpkgs.nixlore.dev>
References: <377239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377239/commits/2984b9fc1abd600a9641216907a2ef07a51b09c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steam-unwrapped/force-overwrite-bootstrap.patch | 13 +++++++++++++
 pkgs/by-name/st/steam-unwrapped/package.nix         |  7 +++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-unwrapped/force-overwrite-bootstrap.patch

diff --git a/pkgs/by-name/st/steam-unwrapped/force-overwrite-bootstrap.patch b/pkgs/by-name/st/steam-unwrapped/force-overwrite-bootstrap.patch
new file mode 100644
index 000000000000..0516f5d68564
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/force-overwrite-bootstrap.patch
@@ -0,0 +1,13 @@
+diff --git a/bin_steam.sh b/bin_steam.sh
+index 49f9d8a..48f4379 100755
+--- a/bin_steam.sh
++++ b/bin_steam.sh
+@@ -297,7 +297,7 @@ fi
+ # Leave a copy of the bootstrap tarball in ~/.steam so that Steam can
+ # re-bootstrap itself if required
+ if ! cmp -s "$LAUNCHSTEAMBOOTSTRAPFILE" "$LAUNCHSTEAMDIR/bootstrap.tar.xz"; then
+-    cp "$LAUNCHSTEAMBOOTSTRAPFILE" "$LAUNCHSTEAMDIR/bootstrap.tar.xz"
++    cp -f "$LAUNCHSTEAMBOOTSTRAPFILE" "$LAUNCHSTEAMDIR/bootstrap.tar.xz"
+ fi
+ 
+ # go to the install directory and run the client
diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
index 8b6750a59381..7828feba494e 100644
--- a/pkgs/by-name/st/steam-unwrapped/package.nix
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -15,6 +15,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-r6Lx3WJx/StkW6MLjzq0Cv02VONUJBoxy9UQAPfm/Hc=";
   };
 
+  patches = [
+    # We copy the bootstrap file from the store, where it's read-only,
+    # so future attempts to update it with bare "cp" will fail.
+    # So, use "cp -f" to force an overwrite.
+    ./force-overwrite-bootstrap.patch
+  ];
+
   makeFlags = [
     "DESTDIR=$(out)"
     "PREFIX="
