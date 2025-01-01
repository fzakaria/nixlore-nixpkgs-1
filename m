From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspf2: fix build
Date: Wed, 01 Jan 2025 18:55:31 +0000
Message-ID: <370009.c2567111674@nixpkgs.nixlore.dev>
In-Reply-To: <370009@nixpkgs.nixlore.dev>
References: <370009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370009#issuecomment-2567111674
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
libspf2> /nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../..     -Wall -c -o __ns_initparse.lo __ns_initparse.c
libspf2> libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../.. -Wall -c __ns_initparse.c  -fPIC -DPIC -o .libs/__ns_initparse.o
libspf2> __ns_initparse.c: In function '__ns_parserr':
libspf2> __ns_initparse.c:165:13: error: implicit declaration of function 'dn_expand' []
libspf2>   165 |         b = dn_expand(handle->_msg, handle->_eom,
libspf2>       |             ^~~~~~~~~
libspf2> __ns_initparse.c: At top level:
libspf2> __ns_initparse.c:19:19: warning: 'rcsid' defined but not used []
libspf2>    19 | static const char rcsid[] = "$Id: ns_parse.c,v 1.3.2.1 2003/06/27 03:51:42 marka Exp $";
libspf2>       |                   ^~~~~
libspf2> make[4]: *** [Makefile:448: __ns_initparse.lo] Error 1
libspf2> make[4]: Leaving directory '/build/source/src/libreplace'
libspf2> make[3]: *** [Makefile:463: all-recursive] Error 1
libspf2> make[3]: Leaving directory '/build/source/src/libreplace'
libspf2> make[2]: *** [Makefile:357: all-recursive] Error 1
libspf2> make[2]: Leaving directory '/build/source/src'
libspf2> make[1]: *** [Makefile:413: all-recursive] Error 1
libspf2> make[1]: Leaving directory '/build/source'
libspf2> make: *** [Makefile:343: all] Error 2
error: builder for '/nix/store/zbd5kwpsg9m491czhf4jccmwhsf686rq-libspf2-2.2.13.drv' failed with exit code 2
```

this was the error before this "fix"
