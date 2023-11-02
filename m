From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init non-bootstrap stage0-posix tools
Date: Thu, 02 Nov 2023 18:38:28 +0000
Message-ID: <262744.rc1380632042@nixpkgs.nixlore.dev>
In-Reply-To: <262744.patch.f1a2feaa969f@nixpkgs.nixlore.dev>
References: <262744@nixpkgs.nixlore.dev> <262744.patch.f1a2feaa969f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262744#discussion_r1380632042
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +, which
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mescc-tools";
> +  version = "unstable-2023-05-23";
> +
> +  src = fetchgit {

You can use the savannah fetcher, it'll use the HTTP zip endpoint and save you from downloading the git history:

```diff
diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
index 2c87ec13df39..dfaf152754a9 100644
--- a/pkgs/by-name/me/mescc-tools/package.nix
+++ b/pkgs/by-name/me/mescc-tools/package.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchgit
+, fetchFromSavannah
 , m2libc
 , which
 }:
@@ -9,11 +9,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mescc-tools";
   version = "unstable-2023-05-23";
 
-  src = fetchgit {
-    url = "https://git.savannah.gnu.org/git/mescc-tools.git";
+  src = fetchFromSavannah {
+    repo = "mescc-tools";
     rev = "632357f807b7a5e518d1df368d465aebc7b4d139";
     hash = "sha256-jFDrmzsjKEQKOKlsch1ceWtzUhoJAJVyHjXGVhjE9/U=";
-    fetchSubmodules = false;
   };
 
   # Don't use vendored M2libc
```
