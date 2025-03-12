From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.pkgsStatic.perl: duplicate function definitions
Date: Wed, 12 Mar 2025 13:10:25 +0000
Message-ID: <389201.c2717837195@nixpkgs.nixlore.dev>
In-Reply-To: <389201@nixpkgs.nixlore.dev>
References: <389201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389201#issuecomment-2717837195
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it for my setup by patching the Makefile.PL. Its not great, but it works.

```
diff --git a/ext/re/Makefile.PL b/ext/re/Makefile.PL
--- a/ext/re/Makefile.PL
+++ b/ext/re/Makefile.PL
@@ -27,8 +27,9 @@
     }
 }
 
 my $defines = '-DPERL_EXT_RE_BUILD -DPERL_EXT_RE_DEBUG -DPERL_EXT';
+$defines .= ' -DPERL_EXT_RE_STATIC';
 my %args;
 for my $arg (@ARGV) {
     $args{$1} = $2 if $arg =~ /^(\w+)=(.*)$/;
 }

```
