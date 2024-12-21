From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/man-db: set `preferLocalBuild = true`
Date: Sat, 21 Dec 2024 03:11:40 +0000
Message-ID: <366991.patch.d737091da31e@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991/commits/d737091da31ed676b4b474f92f1687b510769136
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we _must_ build, prefer building locally since we probably already have the manpages here. Otherwise, Nix would send all the manpages to a remote builder which isn't likely to be much faster since building the DB is single-threaded. Hopefully a best-of-both worlds between keeping or removing https://github.com/NixOS/nixpkgs/commit/39e63f110e2b8607e4142e1461d08fb20b36497e.
---
 nixos/modules/misc/man-db.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index dc6af4fe9692..50ae6d790789 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -82,6 +82,7 @@ in
           pkgs.runCommand "man-cache"
             {
               nativeBuildInputs = [ buildPackage ];
+              preferLocalBuild = true;
             }
             ''
               echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
