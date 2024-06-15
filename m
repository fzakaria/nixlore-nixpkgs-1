From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lisp-modules: Add coalton
Date: Sat, 15 Jun 2024 14:12:32 +0000
Message-ID: <319688.c2169736286@nixpkgs.nixlore.dev>
In-Reply-To: <319688@nixpkgs.nixlore.dev>
References: <319688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319688#issuecomment-2169736286
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for doing this. I wanted to look at coalton for a long time and this makes it easier. But I do get stuck on testing this:
```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/pull/319688/head.tar.gz -p 'sbcl.withPackages (ps: [ps.coalton])' --run "sbcl --eval '(require :asdf)' --eval '(require :coalton)'"
...
* (in-package :coalton-user)
#<COMMON-LISP:PACKAGE "COALTON-USER">
* (coalton (EConst 1))

debugger invoked on a COALTON-IMPL/TYPECHECKER/BASE:TC-ERROR in thread
#<THREAD tid=114149 "main thread" RUNNING {10003E0143}>:
  error: Unknown variable
  --> COALTON (NIL):1:10
   |
 1 |  (COALTON (ECONST 1))
   |            ^^^^^^ unknown variable


Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [ABORT] Exit debugger, returning to top level.

(COALTON-IMPL/TYPECHECKER/TC-ENV:TC-ENV-LOOKUP-VALUE #S(COALTON-IMPL/TYPECHECKER/TC-ENV:TC-ENV :ENV #<COALTON-IMPL/TYPECHECKER/ENVIRONMENT:ENVIRONMENT {100BAA5463}> :TY-TABLE #<COMMON-LISP:HASH-TABLE :TEST COMMON-LISP:EQ :COUNT 0 {100BB25503}>) #S(COALTON-IMPL/PARSER/EXPRESSION:NODE-VARIABLE :SOURCE (10 . 16) :NAME ECONST) #S(COALTON-IMPL/ERROR:COALTON-FILE :STREAM #<SB-IMPL::STRING-INPUT-STREAM {7FB9B428F833}> :NAME "COALTON (NIL)"))
   error finding frame source: Package PARSER does not exist.

                                 Stream: #<SB-SYS:FD-STREAM for "file /nix/store/zx2l81lw8hqrg6rh4f0my6rw7h4aj5ax-source/src/typechecker/tc-env.lisp" {100BB39C63}>
   source: COMMON-LISP:NIL
0]
```
Any idea what I am doing wrong ?
