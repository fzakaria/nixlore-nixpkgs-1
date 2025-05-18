From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polipo: drop
Date: Sun, 18 May 2025 07:16:55 +0000
Message-ID: <408271.patch.b839d037ce66@nixpkgs.nixlore.dev>
In-Reply-To: <408271@nixpkgs.nixlore.dev>
References: <408271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408271/commits/b839d037ce66643994f546110bfe1d585ae42b9f
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't seen activity since 2014 and archived the project in 2021. There's no longer a need for HTTP proxies
---
 pkgs/by-name/po/polipo/package.nix | 33 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/po/polipo/package.nix

diff --git a/pkgs/by-name/po/polipo/package.nix b/pkgs/by-name/po/polipo/package.nix
deleted file mode 100644
index f050199942c0..000000000000
--- a/pkgs/by-name/po/polipo/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  texinfo,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "polipo";
-  version = "1.1.1";
-
-  src = fetchurl {
-    url = "http://www.pps.univ-paris-diderot.fr/~jch/software/files/polipo/${pname}-${version}.tar.gz";
-    sha256 = "05g09sg9qkkhnc2mxldm1w1xkxzs2ylybkjzs28w8ydbjc3pand2";
-  };
-
-  buildInputs = [ texinfo ];
-  makeFlags = [
-    "PREFIX=$(out)"
-    "LOCAL_ROOT=$(out)/share/polipo/www"
-  ];
-
-  meta = with lib; {
-    homepage = "http://www.pps.jussieu.fr/~jch/software/polipo/";
-    description = "Small and fast caching web proxy";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.all;
-    knownVulnerabilities = [
-      "Unmaintained upstream: https://github.com/jech/polipo/commit/4d42ca1b5849"
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fcd82403651f..345e042bd1b9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1540,6 +1540,7 @@ mapAliases {
 
   PlistCpp = plistcpp; # Added 2024-01-05
   pocket-updater-utility = pupdate; # Added 2024-01-25
+  polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
   poppler_utils = poppler-utils; # Added 2025-02-27
   powerline-rs = throw "'powerline-rs' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   premake3 = throw "'premake3' has been removed since it is unmaintained. Consider using 'premake' instead"; # Added 2025-05-10
