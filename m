From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warp-terminal: add missing lib `alsa-lib`
Date: Fri, 20 Dec 2024 14:56:05 +0000
Message-ID: <366843.patch.dfe155f763f7@nixpkgs.nixlore.dev>
In-Reply-To: <366843@nixpkgs.nixlore.dev>
References: <366843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366843/commits/dfe155f763f7cc4e0779ce4fc2854317abc3ab20
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 41d4a1cbe2e6..7aebef84c432 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   undmg,
   zstd,
+  alsa-lib,
   curl,
   fontconfig,
   libglvnd,
@@ -48,6 +49,7 @@ let
     ];
 
     buildInputs = [
+      alsa-lib # libasound.so.2
       curl
       fontconfig
       (lib.getLib stdenv.cc.cc) # libstdc++.so libgcc_s.so
