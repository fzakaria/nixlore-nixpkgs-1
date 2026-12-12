From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] x16: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:05:20 +0000
Message-ID: <601204.patch.5d8ce6e2c56d@nixpkgs.nixlore.dev>
In-Reply-To: <601204@nixpkgs.nixlore.dev>
References: <601204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601204/commits/5d8ce6e2c56d3189b403a8fca9f43690fcb8c36b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/x1/x16/package.nix b/pkgs/by-name/x1/x16/package.nix
index ce220b559bd4..c6e62f3d2db3 100644
--- a/pkgs/by-name/x1/x16/package.nix
+++ b/pkgs/by-name/x1/x16/package.nix
@@ -30,11 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL2
     zlib
   ];
 
+  makeFlags = [ "SDL2CONFIG=${lib.getExe' (lib.getDev SDL2) "sdl2-config"}" ];
+
   installPhase = ''
     runHook preInstall
 
