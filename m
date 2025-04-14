From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Mon, 14 Apr 2025 18:13:51 +0000
Message-ID: <390476.c2802537815@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#issuecomment-2802537815
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream released 2.9.2 recently. This might need a bump, and this definitely needs fixing of merge conflicts.

I agree, since it is just this small patch to switch this PR to the latest release:
```patch
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index e4a5bbd925da..e973bcadf4bb 100644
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
 
@@ -87,11 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://946495.bugs.gentoo.org/attachment.cgi?id=914594";
       hash = "sha256-FVCpfkOe8a7zRG7QXoBu6i8I4sFu2i/j+E9uKPGmcec=";
     })
-    # https://github.com/prusa3d/PrusaSlicer/pull/14010
-    (fetchpatch {
-      url = "https://github.com/prusa3d/PrusaSlicer/commit/cdc3db58f9002778a0ca74517865527f50ade4c3.patch";
-      hash = "sha256-zgpGg1jtdnCBaWjR6oUcHo5sGuZx5oEzpux3dpRdMAM=";
-    })
+    # # https://github.com/prusa3d/PrusaSlicer/pull/14010
+    # (fetchpatch {
+    #   url = "https://github.com/prusa3d/PrusaSlicer/commit/cdc3db58f9002778a0ca74517865527f50ade4c3.patch";
+    #   hash = "sha256-zgpGg1jtdnCBaWjR6oUcHo5sGuZx5oEzpux3dpRdMAM=";
+    # })
   ];
 
   nativeBuildInputs = [
```
I would also suggest to skip `2.9.1`

Edit: just built and ran `2.9.2` so far nothing odd happened.
