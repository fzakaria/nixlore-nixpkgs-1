From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Fri, 13 Dec 2024 00:40:50 +0000
Message-ID: <363469.rc1883078643@nixpkgs.nixlore.dev>
In-Reply-To: <363469.rc1881406020@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.rc1881406020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1883078643
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,94 @@
> [...]
> -  buildInputs = [ gtk4 libadwaita ];
> -
> -  runtimeDeps = [
> +  buildInputs = [
> +    libnick
> +    boost
> +    curl
> +    libsecret

Would using `propagatedBuildInputs` in libnick for curl and libsecret be a viable solution here? I assume there's a far cleaner wrapper for this purpose. 

```diff
2 files changed, 5 insertions(+), 5 deletions(-)
pkgs/by-name/li/libnick/package.nix   | 8 +++++---
pkgs/by-name/pa/parabolic/package.nix | 2 --

modified   pkgs/by-name/li/libnick/package.nix
@@ -45,15 +45,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       boost
-      curl
       maddy-markdown
     ]
     ++ lib.optionals stdenv.hostPlatform.isUnix [
       glib
       openssl
     ]
-    ++ lib.optional stdenv.hostPlatform.isWindows sqlcipher
-    ++ lib.optional withLibsecret libsecret;
+    ++ lib.optional stdenv.hostPlatform.isWindows sqlcipher;
+
+  propagatedBuildInputs = [
+    curl
+  ] ++ lib.optional withLibsecret libsecret;
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
modified   pkgs/by-name/pa/parabolic/package.nix
@@ -52,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libnick
     boost
-    curl
-    libsecret
     glib
     gtk4
     libadwaita
```
