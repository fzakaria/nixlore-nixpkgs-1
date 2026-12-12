From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] automysqlbackup: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 10:58:25 +0000
Message-ID: <601243.patch.a59cf3debc13@nixpkgs.nixlore.dev>
In-Reply-To: <601243@nixpkgs.nixlore.dev>
References: <601243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601243/commits/a59cf3debc1311c3057150a156b91fd9724cff1a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automysqlbackup/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/au/automysqlbackup/package.nix b/pkgs/by-name/au/automysqlbackup/package.nix
index 1db5b17c67c1..1e565b8db85c 100644
--- a/pkgs/by-name/au/automysqlbackup/package.nix
+++ b/pkgs/by-name/au/automysqlbackup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   mariadb,
   mailutils,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-C0p1AY4yIxybQ6a/HsE3ZTHumtvQw5kKM51Ap+Se0ZI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of automysqlbackup
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     mkdir -p $out/bin $out/etc
 
