From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omping: drop
Date: Sat, 10 May 2025 16:01:13 +0000
Message-ID: <405929.patch.4f4d09f68d3e@nixpkgs.nixlore.dev>
In-Reply-To: <405929@nixpkgs.nixlore.dev>
References: <405929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405929/commits/4f4d09f68d3e205109bd52128f4f0d68894f56ca
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is archived and this release is from 2016
---
 pkgs/by-name/om/omping/package.nix | 42 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/om/omping/package.nix

diff --git a/pkgs/by-name/om/omping/package.nix b/pkgs/by-name/om/omping/package.nix
deleted file mode 100644
index 4e39e8294d83..000000000000
--- a/pkgs/by-name/om/omping/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "omping";
-  version = "0.0.5";
-
-  src = fetchFromGitHub {
-    owner = "troglobit";
-    repo = "omping";
-    rev = version;
-    sha256 = "1f0vsbnhxp7bbgdnfqshryx3nhz2sqdnxdj068s0nmzsh53ckbf7";
-  };
-
-  patches = [
-    # This can go in 0.0.6+
-    (fetchpatch {
-      url = "https://github.com/troglobit/omping/commit/08a31ec1a6eb4e8f88c301ef679c3b6f9893f333.patch";
-      sha256 = "1xafyvd46bq53w2zvjw8bdw7vjqbrcrr21cyh6d0zfcn4gif1k0f";
-      name = "fix_manpage_install.patch";
-    })
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Open Multicast Ping (omping) is a tool for testing IPv4/IPv6 multicast connectivity on a LAN";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    inherit (src.meta) homepage;
-    mainProgram = "omping";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08350e4c731c..bc1a71828ba1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1382,6 +1382,7 @@ mapAliases {
   opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
   orchis = throw "'orchis' has been renamed to/replaced by 'orchis-theme'"; # Converted to throw 2024-10-17
+  omping = throw "'omping' has been removed because its upstream has been archived"; # Added 2025-05-10
   onlyoffice-bin = onlyoffice-desktopeditors; # Added 2024-09-20
   onlyoffice-bin_latest = onlyoffice-bin; # Added 2024-07-03
   onlyoffice-bin_7_2 = throw "onlyoffice-bin_7_2 has been removed. Please use the latest version available under onlyoffice-bin"; # Added 2024-07-03
