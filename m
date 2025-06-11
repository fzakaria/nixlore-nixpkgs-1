From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: 4.17.2 -> 5.0.0
Date: Wed, 11 Jun 2025 19:46:20 +0000
Message-ID: <415922.c2963964892@nixpkgs.nixlore.dev>
In-Reply-To: <415922@nixpkgs.nixlore.dev>
References: <415922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415922#issuecomment-2963964892
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love how upstream devs like to make our job a little bit frustrating every day.

```patch
diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index 4ad2ec751b75..b4277db942c3 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir $out
-    cp compiled/adminer-${finalAttrs.version}.php $out/adminer.php
+    cp compiled/adminneo-${finalAttrs.version}.php $out/adminneo.php
     cp ${./index.php} $out/index.php
 
     ${lib.optionalString (theme != null) ''
@@ -43,9 +43,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ''}
 
     # Copy base plugin
-    mkdir -p $out/plugins
-    cp plugins/plugin.php $out/plugins/plugin.php
-
     ${lib.optionalString (plugins != [ ]) ''
       cp plugins/*.php $out/plugins/
       cp ${writeText "$out/plugins.json" ''

```
Even though this technically fixes the build, so many breaking changes to account for.
They reimplemented how plugins work, they reimplemented their themes. So many things I do not want to deal with now.

I do not use this package nor I use any php related stuff.

@drupol can I just remove myself from maintainers or remove the whole package?

It's been few months since the original adminer project has been revived, and so there aren't any need for its forks like this one now.

So far as I can see there is one user of it: https://github.com/search?q=adminerneo%20path%3A*.nix&type=code
