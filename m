From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lavalauncher: use fetchFromSourcehut
Date: Sat, 07 Sep 2024 02:44:30 +0000
Message-ID: <340239.patch.0121c9a1a5b1@nixpkgs.nixlore.dev>
In-Reply-To: <340239@nixpkgs.nixlore.dev>
References: <340239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340239/commits/0121c9a1a5b1c9ff577b3eb50216a01369120d32
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavalauncher/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/lavalauncher/package.nix b/pkgs/by-name/la/lavalauncher/package.nix
index bb9ea7d70bf6..aaaae6de6b5c 100644
--- a/pkgs/by-name/la/lavalauncher/package.nix
+++ b/pkgs/by-name/la/lavalauncher/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   cairo,
-  fetchgit,
+  fetchFromSourcehut,
   librsvg,
   libxkbcommon,
   meson,
@@ -18,10 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lavalauncher";
   version = "2.1.1";
 
-  src = fetchgit {
-    url = "https://git.sr.ht/~leon_plickat/lavalauncher";
+  src = fetchFromSourcehut {
+    pname = "lavalauncher-source";
+    inherit (finalAttrs) version;
+    owner = "~leon_plickat";
+    repo = "lavalauncher";
     rev = "v${finalAttrs.version}";
-    sha256 = "hobhZ6s9m2xCdAurdj0EF1BeS88j96133zu+2jb1FMM=";
+    hash = "sha256-hobhZ6s9m2xCdAurdj0EF1BeS88j96133zu+2jb1FMM=";
   };
 
   depsBuildBuild = [ pkg-config ];
