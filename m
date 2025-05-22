From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lem: init at 2.2.0
Date: Thu, 22 May 2025 13:50:11 +0000
Message-ID: <409769.c2901307715@nixpkgs.nixlore.dev>
In-Reply-To: <409769@nixpkgs.nixlore.dev>
References: <409769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409769#issuecomment-2901307715
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log is just over 7000 lines long, so I've included the very end:
```
; compiling file "/nix/store/gv3rrdpc4nz1vv7agy9s66npkgcc08zx-sbcl-lem-2.2.0/share/lem/.bundle-libs/software/micros-ref-994d4d67467ec1b6eddacad9dba385b42101679e/backend/backend.lisp" (wr>

; file: /nix/store/gv3rrdpc4nz1vv7agy9s66npkgcc08zx-sbcl-lem-2.2.0/share/lem/.bundle-libs/software/micros-ref-994d4d67467ec1b6eddacad9dba385b42101679e/backend/backend.lisp
; in: DEFUN %UTF8-ENCODE
;     (MICROS/BACKEND::%UTF8-ENCODE (CODE-CHAR 65533) MICROS/BACKEND::BUFFER
;      MICROS/BACKEND::START MICROS/BACKEND::END)
;
; note: deleting unreachable code
;
; caught WARNING:
;   Constant
;     #\REPLACEMENT_CHARACTER conflicts with its asserted type
;     (UNSIGNED-BYTE 31).
;   See also:
;     The SBCL Manual, Node "Handling of Types"


; wrote /nix/store/gv3rrdpc4nz1vv7agy9s66npkgcc08zx-sbcl-lem-2.2.0/share/lem/.bundle-libs/software/micros-ref-994d4d67467ec1b6eddacad9dba385b42101679e/backend/backend-tmp3BPE71HR.fasl
; compilation finished in 0:00:00.173

debugger invoked on a UIOP/LISP-BUILD:COMPILE-FILE-ERROR in thread
#<THREAD tid=2076 "main thread" RUNNING {12003C8143}>:
  COMPILE-FILE-ERROR while compiling #<CL-SOURCE-FILE "micros" "sbcl" "backend">

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [RETRY                        ] Retry
                                     compiling #<CL-SOURCE-FILE "micros" "sbcl" "backend">.
  1: [ACCEPT                       ] Continue, treating
                                     compiling #<CL-SOURCE-FILE "micros" "sbcl" "backend">
                                     as having been successful.
  2:                                 Retry ASDF operation.
  3: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  4: [ABORT                        ] Exit debugger, returning to top level.

(UIOP/LISP-BUILD:CHECK-LISP-COMPILE-RESULTS NIL T T "~/asdf-action::format-action/" ((#<ASDF/LISP-ACTION:COMPILE-OP > . #<ASDF/LISP-ACTION:CL-SOURCE-FILE "micros" "sbcl" "backend">)))
   error finding frame source: Bogus form-number: the source file has probably
                               changed too much to cope with.
   source: NIL
0]
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   caught 1 WARNING condition
;   caught 6 STYLE-WARNING conditions
;   printed 655 notes
* Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mv: cannot stat 'lem': No such file or directory
```
I'm extremely unfamiliar with lisp and its ecosystem, so I don't really know where to start debugging this. Help is appreciated.
