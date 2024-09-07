From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [perl-updates] pkgsStatic.perl: fix build
Date: Sat, 07 Sep 2024 12:03:52 +0000
Message-ID: <338838.c2335165920@nixpkgs.nixlore.dev>
In-Reply-To: <338838@nixpkgs.nixlore.dev>
References: <338838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338838#issuecomment-2335165920
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like my change accidentally added `-Dcc` for cross.
```diff
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 0275423cb08e..03329957704f 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -104,12 +104,12 @@ stdenv.mkDerivation (rec {
       "-Dglibpth=\"\""
       "-Ddefault_inc_excludes_dot"
     ]
-    else [
+    else ([
       "-de"
       "-Dprefix=${placeholder "out"}"
       "-Dman1dir=${placeholder "out"}/share/man/man1"
       "-Dman3dir=${placeholder "out"}/share/man/man3"
-    ]) ++
+    ] ++
     (if stdenv.hostPlatform.isStatic
     then [
       "-Dcc=${stdenv.cc.targetPrefix}cc"
@@ -120,7 +120,7 @@ stdenv.mkDerivation (rec {
     else [
       "-Dcc=cc"
       "-Duseshrplib"
-    ])
+    ])))
     ++ [
       "-Uinstallusrbinperl"
       "-Dinstallstyle=lib/perl5"
```
should fix it.
