From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysqltuner: 1.8.3 -> 2.6.0
Date: Wed, 22 Jan 2025 08:42:12 +0000
Message-ID: <375769.patch.a5197d4bead8@nixpkgs.nixlore.dev>
In-Reply-To: <375769@nixpkgs.nixlore.dev>
References: <375769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375769/commits/a5197d4bead8857cc65489881152bbea641436ec
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysqltuner/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/my/mysqltuner/package.nix b/pkgs/by-name/my/mysqltuner/package.nix
index ebda96763c01..0b67c9066dff 100644
--- a/pkgs/by-name/my/mysqltuner/package.nix
+++ b/pkgs/by-name/my/mysqltuner/package.nix
@@ -4,24 +4,24 @@
   fetchFromGitHub,
   perl,
 }:
-
 stdenv.mkDerivation rec {
   pname = "mysqltuner";
-  version = "1.8.3";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "major";
     repo = "MySQLTuner-perl";
-    rev = version;
-    sha256 = "sha256-ezF0zjQB/KWD5rUcbXx2uwiNLsIJ7ZKMoqkclP7oc98=";
+    rev = "v${version}";
+    hash = "sha256-JIO/auY8E6at9OCIqgKbBz9OhOeZMtQvUoUYPMEVtCg=";
   };
 
   postPatch = ''
     substituteInPlace mysqltuner.pl \
-      --replace '/usr/share' "$out/share"
+      --replace-fail '/usr/share' "$out/share"
   '';
 
   buildInputs = [ perl ];
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
