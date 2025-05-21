From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Wed, 21 May 2025 10:41:01 +0000
Message-ID: <390476.c2897474422@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#issuecomment-2897474422
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to update to 2.9.2 by changing
```
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index e4a5bbd925da..de179dd4eb8b 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -72,12 +72,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.9.1";
+  version = "2.9.2";
 
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-i93P0W2/FQDpBSigKBFIi98fsx4ZAWh3g5fbqXzosss=";
+    hash = "sha256-j/fdEgcFq0nWBLpyapwZIbBIXCnqEWV6Tk+6sTHk/Bc=";
     rev = "version_${finalAttrs.version}";
   };
 
@@ -87,11 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://946495.bugs.gentoo.org/attachment.cgi?id=914594";
       hash = "sha256-FVCpfkOe8a7zRG7QXoBu6i8I4sFu2i/j+E9uKPGmcec=";
     })
-    # https://github.com/prusa3d/PrusaSlicer/pull/14010
-    (fetchpatch {
-      url = "https://github.com/prusa3d/PrusaSlicer/commit/cdc3db58f9002778a0ca74517865527f50ade4c3.patch";
-      hash = "sha256-zgpGg1jtdnCBaWjR6oUcHo5sGuZx5oEzpux3dpRdMAM=";
-    })
   ];
 
   nativeBuildInputs = [

```
