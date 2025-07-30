From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Wed, 30 Jul 2025 21:40:49 +0000
Message-ID: <418255.rc2243915476@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236538455@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236538455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2243915476
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -255,6 +258,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-JBheazg1OFkx8vUl2l8+34BoEPVURBQJHxqntOBYB60=";
> +      includes = [ "src/nspawn/meson.build" ];
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/systemd/systemd/commit/d95818f5221d9b9b19648cffa0cb2407f023b27e.patch";
> +      hash = "sha256-FTpWGec5ivlkyEEDMCPaLE+BH91e7JI0kH8pS88bBDY=";
> +      excludes = [ "test/fuzz/meson.build" ];
> +    })

I hesitate to say it's a good idea to add patches to systemd to disable something so that some other software can build on a platform systemd doesn't even support.

What I'm thinking is basically something like this to make it build on musl:

```patch
index 13e8f55b1f39..21bc5114e38d 100644
--- i/pkgs/by-name/li/linux-pam/package.nix
+++ w/pkgs/by-name/li/linux-pam/package.nix
@@ -66,16 +66,19 @@ stdenv.mkDerivation (finalAttrs: {
     db4
     libxcrypt
   ]
-  ++ lib.optionals stdenv.buildPlatform.isLinux [
-    audit
-    systemdLibs
-  ];
+  ++ lib.optionals stdenv.buildPlatform.isLinux (
+    [
+      audit
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isMusl) [
+      systemdLibs
+    ]
+  );

   enableParallelBuilding = true;

   mesonAutoFeatures = "auto";
   mesonFlags = [
-    (lib.mesonEnable "logind" stdenv.buildPlatform.isLinux)
     (lib.mesonEnable "audit" stdenv.buildPlatform.isLinux)
     (lib.mesonEnable "pam_lastlog" (!stdenv.hostPlatform.isMusl)) # TODO: switch to pam_lastlog2, pam_lastlog is deprecated and broken on ml
     (lib.mesonEnable "pam_unix" true)
@@ -87,6 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "nis" false)
     (lib.mesonBool "xtests" false)
     (lib.mesonBool "examples" false)
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isMusl) [
+    (lib.mesonEnable "logind" stdenv.buildPlatform.isLinux)
   ];

   doCheck = false; # fails
```
