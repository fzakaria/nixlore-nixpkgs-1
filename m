From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gtksourceview5: Mark as broken on x86_64-darwin
Date: Fri, 10 May 2024 14:25:42 +0000
Message-ID: <310597.patch.023afbdb2781@nixpkgs.nixlore.dev>
In-Reply-To: <310597@nixpkgs.nixlore.dev>
References: <310597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310597/commits/023afbdb27810b7a9fef61507c6ea0c9a10a235f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://hydra.nixos.org/job/nixpkgs/trunk/gtksourceview5.x86_64-darwin
ref: https://hydra.nixos.org/job/nixpkgs/trunk/gtksourceview5.aarch64-darwin
---
 pkgs/development/libraries/gtksourceview/5.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtksourceview/5.x.nix b/pkgs/development/libraries/gtksourceview/5.x.nix
index 93f5bb519495..4b5f52c22b77 100644
--- a/pkgs/development/libraries/gtksourceview/5.x.nix
+++ b/pkgs/development/libraries/gtksourceview/5.x.nix
@@ -115,5 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
     license = licenses.lgpl21Plus;
     maintainers = teams.gnome.members;
+    # https://hydra.nixos.org/build/258191535/nixlog/1
+    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 })
