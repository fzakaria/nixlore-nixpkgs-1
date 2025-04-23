From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: 2.32.52 -> 2.32.54
Date: Wed, 23 Apr 2025 20:22:48 +0000
Message-ID: <395227.r2788604817@nixpkgs.nixlore.dev>
In-Reply-To: <395227@nixpkgs.nixlore.dev>
References: <395227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395227#pullrequestreview-2788604817
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@MisileLab passthru tests will fail unless you fix the meta, as pointed out by nadia:
```diff
diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index fb6d419e7969..23da12cc8057 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -108,6 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
       marcin-serwin
     ];
     platforms = lib.platforms.all;
-    pkgConfigModules = [ "sdl2_compat" ];
+    pkgConfigModules = [ "sdl2-compat" ];
   };
 })
```
Would love to get this merged soon, but the fix would be nice before that.
