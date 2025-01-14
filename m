From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ruffle-bin: init at 2025-01-13 (#285887)
Date: Tue, 14 Jan 2025 19:13:15 +0000
Message-ID: <373520.c2590910020@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520#issuecomment-2590910020
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I did take a look at this last night, here's a first-pass of Darwin support:

```nix
diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
index eba8c41733ed..5d93bd5376be 100644
--- a/pkgs/by-name/ru/ruffle-bin/package.nix
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -16,6 +16,11 @@ let
   pname = "ruffle-bin";
   version = "nightly-2025-01-13";
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+  urlPrefix =
+    version:
+    "https://github.com/ruffle-rs/ruffle/releases/download/${version}/ruffle-nightly-${
+      builtins.replaceStrings [ "-" ] [ "_" ] (lib.strings.removePrefix "nightly-" version)
+    }";
 
   x86_64-linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit
@@ -26,9 +31,7 @@ let
       ;
 
     src = fetchurl {
-      url = "https://github.com/ruffle-rs/ruffle/releases/download/${finalAttrs.version}/ruffle-nightly-${
-        builtins.replaceStrings [ "-" ] [ "_" ] (lib.strings.removePrefix "nightly-" finalAttrs.version)
-      }-linux-x86_64.tar.gz";
+      url = "${urlPrefix finalAttrs.version}-linux-x86_64.tar.gz";
       hash = "sha256-pn+3cWgMnH06VCBgRxVGB9Dx9Kxq5IAm6ytLa744OOY=";
     };
 
@@ -71,8 +74,33 @@ let
     '';
   });
 
-  # TODO: Add Darwin support.
-  darwin = null;
+  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+
+    src = fetchurl {
+      url = "${urlPrefix finalAttrs.version}-macos-universal.tar.gz";
+      hash = "sha256-q252R1IVhfa4YC/pwhxK/EEz7/3NOy2uwkMdtKIZE/Q=";
+    };
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      cp -R Ruffle.app "$out/Applications"
+
+      mkdir -p $out/bin
+      ln -s "$out/Applications/Ruffle.app/Contents/MacOS/ruffle" "$out/bin/ruffle"
+
+      runHook postInstall
+    '';
+  });
 
   meta = {
     description = "Nightly pre-built binary release of ruffle, the Adobe Flash Player emulator";
```

Though one issue with this is that merely linking to the binary inside the bundle for the `bin` binary doesn't work very well since then it will later fail to find resources in the application bundle and crash during some operations. So actually it should be a wrapper that does something akin to `open $out/Applications/Ruffle.app`, but I'm not sure the most idiomatic way to do this on Darwin. I'll check it out after work probably.

P.S.: I'm on-board with not using `with` or `rec` but I am not sure that using `finalAttrs` for `version` is an improvement (over just using `${version}` from the let statement directly). At first blush it seems convenient but the only place it's ever used is for the `fetchurl` call, where you'll have to update the FOD hash any time the version changes anyways, so it doesn't make things more convenient for someone overriding.
