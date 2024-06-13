From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcaselector: add missing wrapGAppsHook
Date: Thu, 13 Jun 2024 16:00:18 +0000
Message-ID: <280536.c2166094498@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536#issuecomment-2166094498
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `nix edit nixpkgs#mcaselector` confirmed to be post this merge

`nix build nixpkgs#mcaselector` results in only one file (`mcaselector`) under `./result/bin` with this plain text section:

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/pwrs2khd828iv82v9317lssjg0xcpkim-openjdk-21+35/bin/java' \
    --add-flags '-jar /nix/store/6ddz7ggcjf2pjgf4nn8bxfgw84jk7mv7-mcaselector-2.4/lib/mcaselector/mcaselector.jar' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g19314860ijffhbksw25pl2rcagk7wcx-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g19314860ijffhbksw25pl2rcagk7wcx-dconf-0.40.0-lib/lib/gio/modules'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
(I also tried the same above by going to a `nixpkgs` repo and checking out the merge commit `f965023` with the same results)

Moving to my local checkout with this patch:
```patch
diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
index 4d8127b36265..f2ebe56d07d7 100644
--- a/pkgs/tools/games/minecraft/mcaselector/default.nix
+++ b/pkgs/tools/games/minecraft/mcaselector/default.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {

   nativeBuildInputs = [ jre makeWrapper wrapGAppsHook3 ];

-  dontWrapGApps = true;
+  dontWrapGApps = false;

   installPhase = ''
     runHook preInstall
@@ -29,7 +29,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp $src $out/lib/mcaselector/mcaselector.jar
     makeWrapper ${jre}/bin/java $out/bin/mcaselector \
       --add-flags "-jar $out/lib/mcaselector/mcaselector.jar" \
-      ''${gappsWrapperArgs[@]}

     runHook postInstall
   '';
```
```bash
> nix build .#mcaselector && ls ./result/bin/
.r-xr-xr-x 16k root root  1 Jan  1970  .mcaselector-wrapped
.r-xr-xr-x 16k root root  1 Jan  1970  mcaselector
```
With the relevant section for both files being:
`.mcaselector-wrapped`:
```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/ns7vswbn2xd04n2fp2c3d1vli895gbnh-openjdk-21+35/bin/java' \
    --add-flags '-jar /nix/store/xckn3ldqj34rm4qr0n858mmjzrn2fd55-mcaselector-2.4/lib/mcaselector/mcaselector.jar'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```

`mcaselector`:
```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/xckn3ldqj34rm4qr0n858mmjzrn2fd55-mcaselector-2.4/bin/.mcaselector-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/kiw21a3r5dbr60x7f3hw4xxs4926380a-librsvg-2.58.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/a2xf8sr12rcps2175198hhy5n2z3ifl1-gsettings-desktop-schemas-46.0/share/gsettings-schemas/gsettings-desktop-schemas-46.0:/nix/store/5vsqfbim3kvkhinmw0shv9a4ag2dwkd4-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
