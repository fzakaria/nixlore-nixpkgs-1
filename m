From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuneLite no longer able to use GPU (GPU/117 HD plugins fail)
Date: Sat, 02 Dec 2023 20:28:29 +0000
Message-ID: <271739.c1837246400@nixpkgs.nixlore.dev>
In-Reply-To: <271739@nixpkgs.nixlore.dev>
References: <271739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271739#issuecomment-1837246400
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@majiru From the error, it looks like it just can't find the libGL library. It seems to work with the following change:

```diff
@@ -6,6 +6,7 @@
 , jre
 , xorg
 , gitUpdater
+, libGL
 }:
 
 maven.buildMavenPackage rec {
@@ -45,7 +46,7 @@
     ln -s ${desktop}/share/applications/RuneLite.desktop $out/share/applications/RuneLite.desktop
 
     makeWrapper ${jre}/bin/java $out/bin/runelite \
-      --prefix LD_LIBRARY_PATH : "${xorg.libXxf86vm}/lib" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [xorg.libXxf86vm libGL]}" \
       --add-flags "-jar $out/share/RuneLite.jar"
   '';
```
