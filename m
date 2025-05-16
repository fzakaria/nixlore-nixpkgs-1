From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Fri, 16 May 2025 22:16:53 +0000
Message-ID: <407732.c2887765894@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2887765894
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea... But it'll need to go through staging.
```patch
diff --git a/pkgs/by-name/sd/sdl2-compat/setup-hook.sh b/pkgs/by-name/sd/sdl2-compat/setup-hook.sh
index 0119926491af..0b031d53e1b5 100644
--- a/pkgs/by-name/sd/sdl2-compat/setup-hook.sh
+++ b/pkgs/by-name/sd/sdl2-compat/setup-hook.sh
@@ -4,4 +4,9 @@ addSDL2Path () {
   fi
 }
 
+setDummySdlVideoDriver () {
+  export SDL_VIDEODRIVER=dummy
+}
+
 addEnvHooks "$hostOffset" addSDL2Path
+preCheckHooks+=(setDummySdlVideoDriver)
```

This way, anything using `sdl2-compat` in `checkPhase` would have the dummy driver set up. But this is a mass rebuild, so for now you probably should just add this env var to gym instead.
