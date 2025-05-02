From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] opencv: show unsupported platform in ICV error
Date: Fri, 02 May 2025 13:26:45 +0000
Message-ID: <403629.patch.01fb069ed21e@nixpkgs.nixlore.dev>
In-Reply-To: <403629@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629/commits/01fb069ed21e61f09d3205e3f4949d8e65fbf4c4
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index d8e1d172d890..32a4e4a03384 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -157,7 +157,7 @@ let
       else if effectiveStdenv.hostPlatform.system == "x86_64-darwin" then
         { ${name "mac_intel64"} = ""; }
       else
-        throw "ICV is not available for this platform (or not yet supported by this package)";
+        throw "ICV is not available for ${effectiveStdenv.hostPlatform.system} (or not yet supported by this package)";
     dst = ".cache/ippicv";
   };
 
