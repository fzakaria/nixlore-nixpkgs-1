From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram --set PERL5LIB is incompatible with perl -T
Date: Sat, 12 Oct 2024 13:19:30 +0000
Message-ID: <263396.c2408563391@nixpkgs.nixlore.dev>
In-Reply-To: <263396@nixpkgs.nixlore.dev>
References: <263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263396#issuecomment-2408563391
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only fix I can think of is to get upstream perl to have another way to configure deps.

It kind of has with `BEGIN { use lib '<PATH>'; };`; although this requires modifying the original file, and cannot really applied in a wrapper, I think.
For munin, I did the following to make `cgi-graph` work:
```
munin = super.munin.overrideAttrs (oldAttrs: let
      incText = ''
        use strict;
        BEGIN {
          use lib '$out/${super.perlPackages.perl.libPrefix}';
          use lib '${with super.perlPackages; makePerlPath [LogLog4perl]}';
          use lib '${with super.perlPackages; makePerlPath [IOSocketINET6]}';
          use lib '${with super.perlPackages; makePerlPath [Socket6]}';
          use lib '${with super.perlPackages; makePerlPath [URI]}';
          use lib '${with super.perlPackages; makePerlPath [DBFile]}';
          use lib '${with super.perlPackages; makePerlPath [TimeDate]}';
          use lib '${with super.perlPackages; makePerlPath [HTMLTemplate]}';
          use lib '${with super.perlPackages; makePerlPath [FileCopyRecursive]}';
          use lib '${with super.perlPackages; makePerlPath [FCGI]}';
          use lib '${with super.perlPackages; makePerlPath [CGI]}';
          use lib '${with super.perlPackages; makePerlPath [CGIFast]}';
          use lib '${with super.perlPackages; makePerlPath [NetCIDR]}';
          use lib '${with super.perlPackages; makePerlPath [NetSNMP]}';
          use lib '${with super.perlPackages; makePerlPath [NetServer]}';
          use lib '${with super.perlPackages; makePerlPath [ListMoreUtils]}';
          use lib '${with super.perlPackages; makePerlPath [DBDPg]}';
          use lib '${with super.perlPackages; makePerlPath [LWP]}';
          use lib '${with super.perlPackages; makePerlPath [super.rrdtool]}';
        };
      '';
    in {
      postFixup = oldAttrs.postFixup + ''
        sed -i -e "s|use strict;|${lib.strings.stringAsChars (x: if x == "\n" then " " else x) incText}|g" $out/www/cgi/.munin-cgi-graph-wrapped
      '';
    });
```
