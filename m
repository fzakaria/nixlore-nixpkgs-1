From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-{input,video}-*: remove darwin exclusions
Date: Sun, 20 Apr 2025 15:07:36 +0000
Message-ID: <399650.c2817208671@nixpkgs.nixlore.dev>
In-Reply-To: <399650@nixpkgs.nixlore.dev>
References: <399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399650#issuecomment-2817208671
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl OpenGL is now unlocked for build and fails

```
[0m[1mpogl_gl_Mult_Prog.c:1832:14: [0m[0;1;31merror: [0m[1mincompatible integer to pointer conversion initializing 'GLhandleARB' (aka 'void *') with an expression of type 'unsigned int' [-Wint-conversion][0m
 1832 |         GLhandleARB     obj = ([0;34munsigned[0m [0;34mint[0m)SvUV(ST([0;32m0[0m))[0m
      | [0;1;32m                        ^     ~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;35mwarning: [0m[1m'(' and '{' tokens introducing statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:27: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                          ^~~~~~~~~~
[0m[1m./ppport.h:4001:28: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_START'[0m
 4001 | #  define STMT_START    ([0;34mvoid[0m)( [0;33m/* gcc supports ``({ STATEMENTS; })'' */[0m
      | [0;1;32m                              ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;36mnote: [0m'{' token is here[0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:38: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                     ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;35mwarning: [0m[1m'(' and '{' tokens introducing statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:57: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                        ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:325:5: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  325 |     STMT_START {                                        \[0m
      | [0;1;32m    ^~~~~~~~~~
[0m[1m./ppport.h:4001:28: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_START'[0m
 4001 | #  define STMT_START    ([0;34mvoid[0m)( [0;33m/* gcc supports ``({ STATEMENTS; })'' */[0m
      | [0;1;32m                              ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;36mnote: [0m'{' token is here[0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:57: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                        ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:325:16: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  325 |     STMT_START {                                        \[0m
      | [0;1;32m               ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;35mwarning: [0m[1m'}' and ')' tokens terminating statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:57: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                        ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:330:5: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  330 |     } STMT_END[0m
      | [0;1;32m    ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;36mnote: [0m')' token is here[0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:57: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                        ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:330:7: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  330 |     } STMT_END[0m
      | [0;1;32m      ^~~~~~~~
[0m[1m./ppport.h:4002:20: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_END'[0m
 4002 | #  define STMT_END      )[0m
      | [0;1;32m                        ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;35mwarning: [0m[1m'}' and ')' tokens terminating statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:70: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                                     ^
[0m[1mpogl_gl_Mult_Prog.c:1847:5: [0m[0;1;36mnote: [0m')' token is here[0m
 1847 |     XSRETURN_EMPTY;[0m
      | [0;1;32m    ^~~~~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:340:72: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN_EMPTY'[0m
  340 | #define XSRETURN_EMPTY    STMT_START {                  XSRETURN([0;32m0[0m); } STMT_END[0m
      | [0;1;32m                                                                       ^~~~~~~~
[0m[1m./ppport.h:4002:20: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_END'[0m
 4002 | #  define STMT_END      )[0m
      | [0;1;32m                        ^
[0m[1mpogl_gl_Mult_Prog.c:1858:14: [0m[0;1;31merror: [0m[1mincompatible integer to pointer conversion initializing 'GLhandleARB' (aka 'void *') with an expression of type 'unsigned int' [-Wint-conversion][0m
 1858 |         GLhandleARB     obj = ([0;34munsigned[0m [0;34mint[0m)SvUV(ST([0;32m0[0m))[0m
      | [0;1;32m                        ^     ~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mpogl_gl_Mult_Prog.c:1891:5: [0m[0;1;35mwarning: [0m[1m'(' and '{' tokens introducing statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1891 |     XSRETURN([0;32m1[0m);[0m
      | [0;1;32m    ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:325:5: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  325 |     STMT_START {                                        \[0m
      | [0;1;32m    ^~~~~~~~~~
[0m[1m./ppport.h:4001:28: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_START'[0m
 4001 | #  define STMT_START    ([0;34mvoid[0m)( [0;33m/* gcc supports ``({ STATEMENTS; })'' */[0m
      | [0;1;32m                              ^
[0m[1mpogl_gl_Mult_Prog.c:1891:5: [0m[0;1;36mnote: [0m'{' token is here[0m
 1891 |     XSRETURN([0;32m1[0m);[0m
      | [0;1;32m    ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:325:16: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  325 |     STMT_START {                                        \[0m
      | [0;1;32m               ^
[0m[1mpogl_gl_Mult_Prog.c:1891:5: [0m[0;1;35mwarning: [0m[1m'}' and ')' tokens terminating statement expression appear in different macro expansion contexts [-Wcompound-token-split-by-macro][0m
 1891 |     XSRETURN([0;32m1[0m);[0m
      | [0;1;32m    ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:330:5: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  330 |     } STMT_END[0m
      | [0;1;32m    ^
[0m[1mpogl_gl_Mult_Prog.c:1891:5: [0m[0;1;36mnote: [0m')' token is here[0m
 1891 |     XSRETURN([0;32m1[0m);[0m
      | [0;1;32m    ^~~~~~~~~~~
[0m[1m/nix/store/s5ydgmdk70y4pnjya43jz7w8ns9wj5wn-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level/CORE/XSUB.h:330:7: [0m[0;1;36mnote: [0mexpanded from macro 'XSRETURN'[0m
  330 |     } STMT_END[0m
      | [0;1;32m      ^~~~~~~~
[0m[1m./ppport.h:4002:20: [0m[0;1;36mnote: [0mexpanded from macro 'STMT_END'[0m
 4002 | #  define STMT_END      )[0m
      | [0;1;32m                        ^
[0m[0;1;31mfatal error: [0m[1mtoo many errors emitted, stopping now [-ferror-limit=][0m
```

I don't believe I have to mark it as broken immediately, but let me know if otherwise.
