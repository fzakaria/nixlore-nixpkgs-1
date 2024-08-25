From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntopng: 6.0 -> 6.2
Date: Sun, 25 Aug 2024 11:18:25 +0000
Message-ID: <337227.patch.b71d04bcc6b5@nixpkgs.nixlore.dev>
In-Reply-To: <337227@nixpkgs.nixlore.dev>
References: <337227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337227/commits/b71d04bcc6b5a5526ed493e1c8dda89c9d381e7f
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ntopng/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index e29b1a076eda..134c6f657547 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -28,21 +28,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntopng";
-  version = "6.0";
+  version = "6.2";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "ntopng";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-zLtJ4x1eWtvnd60iNuNkMOX8LinZMEJHSt/Y0FVQ8vw=";
+    hash = "sha256-8PG18mOV/6EcBpKt9kLyI40OLDnpnc2b4IUu9JbK/Co=";
     fetchSubmodules = true;
   };
 
-  patches = lib.optional (!lib.versionOlder rrdtool.version "1.9.0") (fetchpatch {
-    url = "https://github.com/ntop/ntopng/commit/5069aa4a6259bd0830a33f2ece980612dba5ace9.patch";
-    hash = "sha256-CnYzSE39J7pC2wHxp7Xst6g5pzQbpNUynJUVrTrtuOg=";
-  });
-
   preConfigure = ''
     substituteInPlace Makefile.in \
       --replace "/bin/rm" "rm"
