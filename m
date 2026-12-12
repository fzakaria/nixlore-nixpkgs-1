From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cuyo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:38 +0000
Message-ID: <601254.patch.871906e5bfa3@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/871906e5bfa349ea61ec83b510c0147860ea80c6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuyo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cu/cuyo/package.nix b/pkgs/by-name/cu/cuyo/package.nix
index 1f816b9fa00c..1f5166fbafb4 100644
--- a/pkgs/by-name/cu/cuyo/package.nix
+++ b/pkgs/by-name/cu/cuyo/package.nix
@@ -16,12 +16,17 @@ stdenv.mkDerivation {
     sha256 = "17yqv924x7yvwix7yz9jdhgyar8lzdhqvmpvv0any8rdkajhj23c";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
     SDL_mixer
     zlib
   ];
 
+  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+
   meta = {
     homepage = "http://karimmi.de/cuyo";
     description = "Stacking blocks game, with different rules for each level";
