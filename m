From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Tue, 06 Feb 2024 13:41:57 +0000
Message-ID: <270691.rc1479817291@nixpkgs.nixlore.dev>
In-Reply-To: <270691.rc1479397474@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev> <270691.rc1479397474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#discussion_r1479817291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -99,36 +100,33 @@ let
>      else stdenv;
>  in stdenv'.mkDerivation (finalAttrs: {
>    pname = "mpv";
> -  version = "0.36.0";
> +  version = "0.37.0";
>  
> -  outputs = [ "out" "dev" "man" ];
> +  outputs = [ "out" "doc" "man" ];

Please add the following diff to fix it:
```diff
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 02c3aa2ad17a..fa9d1a10bcbf 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -102,7 +102,7 @@
   pname = "mpv";
   version = "0.37.0";

-  outputs = [ "out" "doc" "man" ];
+  outputs = [ "out" "dev" "doc" "man" ];

   src = fetchFromGitHub {
     owner = "mpv-player";
@@ -115,13 +115,17 @@

   patches = [ ./darwin-sigtool-no-deep.patch ];

-  # A trick to patchShebang everything except mpv_identify.sh
   postPatch = ''
+    # A trick to patchShebang everything except mpv_identify.sh
     pushd TOOLS
     mv mpv_identify.sh mpv_identify
     patchShebangs *.py *.sh
     mv mpv_identify mpv_identify.sh
     popd
+
+    # Don't reference compile time dependencies or create a build outputs cycle between out and dev
+    substituteInPlace meson.build \
+      --replace-fail "conf_data.set_quoted('CONFIGURATION', configuration)" "conf_data.set_quoted('CONFIGURATION', '<ommited>')"
   '';

   # Ensure we reference 'lib' (not 'out') of Swift.
```
