From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 126.0.6478.126 -> 126.0.6478.182
Date: Fri, 19 Jul 2024 07:10:43 +0000
Message-ID: <328359.c2238522132@nixpkgs.nixlore.dev>
In-Reply-To: <328359@nixpkgs.nixlore.dev>
References: <328359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328359#issuecomment-2238522132
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can `nixosTests.chromium` be added here as well in `passthru.tests.smoketest`?

```patch
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 57faa260d34a..78cdbc1dc5f0 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, patchelf, makeWrapper, fetchurl, writeScript, testers
+{ lib, stdenv, patchelf, makeWrapper, fetchurl, writeScript, testers, nixosTests
 
 # Linked dynamic libraries.
 , glib, fontconfig, freetype, pango, cairo, libX11, libXi, atk, nss, nspr
@@ -149,6 +149,7 @@ in stdenv.mkDerivation (finalAttrs: {
         command = "${finalAttrs.meta.mainProgram} --version";
         version = "Google Chrome ${finalAttrs.version}";
       };
+      smoke-test = nixosTests.chromium;
     };
 
     updateScript = writeScript "update-google-chrome.sh" ''
```

I ran the test locally but the test seemed to run on chromium, not Google-Chrome.
