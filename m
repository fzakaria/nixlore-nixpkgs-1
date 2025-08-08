From: "labellson" <labellson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 08 Aug 2025 17:57:42 +0000
Message-ID: <364692.c3168873537@nixpkgs.nixlore.dev>
In-Reply-To: <364692@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#issuecomment-3168873537
X-GitHub-Login: labellson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to package touche and find out there's a meson flag pointing to `touchegg.conf` as a fallback when it fails at searching in `XDG_CONFIG_DIRS` https://github.com/flathub/com.github.joseexposito.touche/blob/ac4759a17717419351bf07a0703459629e96cf7d/com.github.joseexposito.touche.yml#L26

Adding `touchegg` as buildinput and passing the `touchegg.conf` to the meson flag allows me to run touche without creating: `/etc/xdg/touchegg/touchegg.conf` or adding the config file to `XDG_CONFIG_DIRS`.

```patch
@@ -20,6 +20,7 @@
 
   libadwaita,
   xorg,
+  touchegg,
 
   nix-update-script,
 }:
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
     xorg.libX11
+    touchegg
   ];
 
   npmDeps = fetchNpmDeps {
@@ -61,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zm6nP7789rDcXqcDKS9z8XIoAlhCzKdscPSueL79dTM=";
   };
 
+  mesonFlags = [
+    (lib.mesonOption "system-config-file-path" "${touchegg.out}/share/touchegg/touchegg.conf")
+  ];
+
   preConfigure = ''
     patchShebangs bundle/scripts
   '';
```
