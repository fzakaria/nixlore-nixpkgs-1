From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 30 Oct 2024 20:34:45 +0000
Message-ID: <352419.rc1823356188@nixpkgs.nixlore.dev>
In-Reply-To: <352419.rc1823071494@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.rc1823071494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823356188
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -167,10 +167,19 @@ let
> [...]
>  
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, qtwayland }: makeSetupHook
>            {
>              name = "wrap-qt6-apps-hook";
>              propagatedBuildInputs = [ makeBinaryWrapper ];
> +            depsTargetTargetPropagated = lib.optionals (lib.meta.availableOn stdenv.targetPlatform qtwayland) [ qtwayland.dev ];

 At least this isn't possible because the plugins depend on $out
 ```
 commit 61c194e81ef971c125969149e1d795a22c2baea1
Author: Artturin <Artturin@artturin.com>
Date:   2024-10-30 22:17:57 +0200

    qt6.qtwayland: add separate output for plugins
    
    and link in the main output in case qt does something weird

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index d3d55685f5fb..e1b19bd907c4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -18,6 +18,14 @@ qtModule {
   buildInputs = [ wayland libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
+  outputs = [ "out" "dev" "plugins" ];
+
+  postInstall = ''
+    mkdir -p $plugins/lib/qt-6/
+    mv $out/lib/qt-6/plugins $plugins/lib/qt-6/
+    ln -s $plugins/lib/qt-6/plugins $out/lib/qt-6/plugins
+  '';
+
   # Replace vendored wayland.xml with our matching version
   # FIXME: remove when upstream updates past 1.23
   postPatch = ''
```
And if we separate and rely on echoing the output to propagated-build-inputs then the people who have added `qtwayland` to `systemPackages` won't have the plugins

Maybe https://github.com/NixOS/nixpkgs/blob/71ccc3b0b040a68100275f497e264c3abf373f58/pkgs/build-support/buildenv/builder.pl#L209
