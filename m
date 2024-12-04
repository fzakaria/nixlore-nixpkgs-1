From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] latencytop: remove
Date: Wed, 04 Dec 2024 09:16:37 +0000
Message-ID: <361708.patch.711695813d75@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/711695813d75308df891208e987604f918438f8a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/latencytop/package.nix | 33 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/la/latencytop/package.nix

diff --git a/pkgs/by-name/la/latencytop/package.nix b/pkgs/by-name/la/latencytop/package.nix
deleted file mode 100644
index bee5fa9f28a7..000000000000
--- a/pkgs/by-name/la/latencytop/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, ncurses, glib, pkg-config, gtk2, util-linux }:
-
-stdenv.mkDerivation rec {
-  pname = "latencytop";
-  version = "0.5";
-
-  postPatch = ''
-    sed -i s,/usr,$out, Makefile
-
-    # Fix #171609
-    substituteInPlace fsync.c --replace /bin/mount ${util-linux}/bin/mount
-  '';
-
-  preInstall = "mkdir -p $out/sbin";
-
-  src = fetchurl {
-    urls = [ "http://latencytop.org/download/latencytop-${version}.tar.gz"
-     "http://dbg.download.sourcemage.org/mirror/latencytop-0.5.tar.gz" ];
-    sha256 = "1vq3j9zdab6njly2wp900b3d5244mnxfm88j2bkiinbvxbxp4zwy";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ncurses glib gtk2 ];
-
-  meta = {
-    homepage = "http://latencytop.org";
-    description = "Tool to show kernel reports on latencies (LATENCYTOP option)";
-    mainProgram = "latencytop";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a756f538ede7..17eec2342880 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -616,6 +616,7 @@ mapAliases {
   larynx = piper-tts; # Added 2023-05-09
   LASzip = laszip; # Added 2024-06-12
   LASzip2 = laszip_2; # Added 2024-06-12
+  latencytop = throw "'latencytop' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   latinmodern-math = lmmath;
   leafpad = throw "'leafpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-10-19
   ledger_agent = ledger-agent; # Added 2024-01-07
