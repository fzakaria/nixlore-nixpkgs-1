From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-editor: 26.2.0 -> 28.0.0
Date: Mon, 02 Jun 2025 19:47:42 +0000
Message-ID: <413298.rc2122019431@nixpkgs.nixlore.dev>
In-Reply-To: <413298.patch.e5abc7460883@nixpkgs.nixlore.dev>
References: <413298@nixpkgs.nixlore.dev> <413298.patch.e5abc7460883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413298#discussion_r2122019431
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basswood-av/default.nix b/pkgs/development/python-modules/basswood-av/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    (cython.overrideAttrs (oldAttrs: rec {

```patch
diff --git a/pkgs/development/python-modules/basswood-av/default.nix b/pkgs/development/python-modules/basswood-av/default.nix
index f7931c5f7303..2216ffce3500 100644
--- a/pkgs/development/python-modules/basswood-av/default.nix
+++ b/pkgs/development/python-modules/basswood-av/default.nix
@@ -8,6 +8,15 @@
   ffmpeg,
 }:

+let
+  cython' = cython.overrideAttrs (oldAttrs: rec {
+    version = "3.1.0";
+    src = oldAttrs.src.override {
+      tag = version;
+      hash = "sha256-3/C0+ygGgNvw75ZN02Q70TLFa1U4jVgWQDG5FGWErTg=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "basswood-av";
   version = "15.2.1";
@@ -20,20 +29,14 @@ buildPythonPackage rec {
     hash = "sha256-GWNMPiNk8nSSm45EaRm1Te0PpCNPSYf62WbPYFY/9H8=";
   };

-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    cython'
+  ];

   nativeBuildInputs = [ pkg-config ];

-  buildInputs = [
-    (cython.overrideAttrs (oldAttrs: rec {
-      version = "3.1.0";
-      src = oldAttrs.src.override {
-        tag = version;
-        hash = "sha256-3/C0+ygGgNvw75ZN02Q70TLFa1U4jVgWQDG5FGWErTg=";
-      };
-    }))
-    ffmpeg
-  ];
+  buildInputs = [ ffmpeg ];

   pythonImportsCheck = [ "bv" ];
```
I think cython should be going into `build-system`
