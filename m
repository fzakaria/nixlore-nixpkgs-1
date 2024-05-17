From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] slight description simplification
Date: Fri, 17 May 2024 12:01:20 +0000
Message-ID: <312432.patch.40490d1bc19d@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/40490d1bc19d0bbfdbaa9e28b5c2053fe6950038
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/options.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/options.nix b/pkgs/development/libraries/ffmpeg/options.nix
index 4c06e2d73174..e42fc153a9d3 100644
--- a/pkgs/development/libraries/ffmpeg/options.nix
+++ b/pkgs/development/libraries/ffmpeg/options.nix
@@ -105,11 +105,10 @@ let
     inherit default; # Default done via ffmpegFlag type
     description =
       let
-        additionalDescription = ": ${default.description}.";
         hasDescription = default.description or null != null;
+        additionalDescription = lib.optionalString hasDescription ": ${default.description}";
       in
-        "Control ${name} support in ffmpeg"
-        + (if hasDescription then additionalDescription else ".");
+        "Control ${name} support in ffmpeg${additionalDescription}.";
   };
 
   inherit (variants) headless small full;
