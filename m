From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.bubble-card: 2.4.0 -> 3.0.0-beta.9
Date: Sat, 07 Jun 2025 19:58:59 +0000
Message-ID: <414812.rc2134113425@nixpkgs.nixlore.dev>
In-Reply-To: <414812.patch.c1a93f9e7a74@nixpkgs.nixlore.dev>
References: <414812@nixpkgs.nixlore.dev> <414812.patch.c1a93f9e7a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414812#discussion_r2134113425
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
> @@ -1,22 +1,24 @@
> [...]
> +    hash = "sha256-UgfbItYBaSiNvl3zmRrS3p/b22XwptCdIf7mA42rGXM=";
>    };
>  
> +  npmDepsHash = "sha256-NSHsw/+dmdc2+yo4/NgT0YMMrCuL8JjRR6MSJ5xQTiE=";
> +
> +  npmBuildScript = "dist";
> +
>    installPhase = ''

Upstream started gzipping the files in https://github.com/Clooos/Bubble-Card/tree/v3.0.0-beta.9/dist with https://github.com/Clooos/Bubble-Card/commit/67dc89acc232a80d101f57e4bc1dd48b2a5ccf88.

And our `$out` is also missing `bubble-modules-example.yaml` (https://github.com/Clooos/Bubble-Card/commit/2c5e58e3232a3caff46d79bb52342c9c99ada070).

How about we drop the list of `install -m0644` in favor of something like 

```diff
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
index 41e1769a42db..be5b2c01888a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
@@ -22,9 +22,7 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    install -m0644 dist/bubble-card.js $out
-    install -m0644 dist/bubble-pop-up-fix.js $out
+    mv dist $out
 
     runHook postInstall
   '';
```

or

```diff
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
index 41e1769a42db..f61fc4f59eaa 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
@@ -22,9 +22,7 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    install -m0644 dist/bubble-card.js $out
-    install -m0644 dist/bubble-pop-up-fix.js $out
+    cp -r dist $out
 
     runHook postInstall
   '';
```
