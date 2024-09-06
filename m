From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [perl-updates] pkgsStatic.perl: fix build
Date: Fri, 06 Sep 2024 16:40:53 +0000
Message-ID: <338838.c2334437975@nixpkgs.nixlore.dev>
In-Reply-To: <338838@nixpkgs.nixlore.dev>
References: <338838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338838#issuecomment-2334437975
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately while it fixed static builds, it looks like this pr broke cross-building of perl.  firstly it gets an error with endianness, but even if I fix that with

```
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 0275423cb08e..ecdcae7f32d9 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (rec {
       "-Dlibpth=\"\""
       "-Dglibpth=\"\""
       "-Ddefault_inc_excludes_dot"
+      "${if stdenv.targetPlatform.isBigEndian then ''-Dbyteorder=4321'' else ''-Dbyteorder=1234''}"
     ]
     else [
       "-de"
```
It ends up building a x86 binary and not a arm binary for `nix build .#pkgsCross.raspberryPi.perl` :-/
