From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Sat, 14 Dec 2024 20:53:11 +0000
Message-ID: <360320.c2543341738@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2543341738
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record the build error I'm getting for stumpwm using sbcl 2.4.11:
```
$ nix build -L github:nixos/nixpkgs/42ea6796bf05358aaab4c47444fc1eca758cd504#sbcl_2_4_11.pkgs.stumpwm
...
; wrote /private/tmp/nix-build-sbcl-stumpwm-22.11.drv-0/source/module-tmpYEMMM7SE.fasl
; compilation finished in 0:00:00.005
; compiling file "/nix/store/3cari6d2j9zbmx52p8vg7ay0k2yz86yj-source/ioloop.lisp" (written 01 JAN 1970 12:00:01 AM):

; file: /nix/store/3cari6d2j9zbmx52p8vg7ay0k2yz86yj-source/ioloop.lisp
; in: DEFMETHOD IO-LOOP (SBCL-IO-LOOP)
;     (MULTIPLE-VALUE-CALL #'SB-UNIX:UNIX-FAST-SELECT
;       (1+ STUMPWM::MAXFD)
;       (ADDR STUMPWM::RFDS)
;       (ADDR STUMPWM::WFDS)
;       (ADDR STUMPWM::EFDS)
;       (STUMPWM::COMPUTE-TIMEOUT))
;
; caught WARNING:
;   Derived type of
;   (SB-ALIEN-INTERNALS:%SAP-ALIEN SB-C::VAR
;                                  (QUOTE
;                                   #<ALIEN-TYPE (* (:STRUCT SB-UNIX:FD-SET))>))
;   is
;     SB-SYS:SYSTEM-AREA-POINTER,
;   conflicting with its asserted type
;     (OR
;      (SB-ALIEN:ALIEN
;       (*
;        (SB-ALIEN:STRUCT SB-UNIX:FD-SET
;         (SB-UNIX::FDS-BITS (ARRAY (SB-ALIEN:UNSIGNED 64) 16) :OFFSET 0))))
;      NULL).
;   See also:
;     The SBCL Manual, Node "Handling of Types"
;
; caught WARNING:
;   Derived type of
;   (SB-ALIEN-INTERNALS:%SAP-ALIEN SB-C::VAR
;                                  (QUOTE
;                                   #<ALIEN-TYPE (* (:STRUCT SB-UNIX:FD-SET))>))
;   is
;     SB-SYS:SYSTEM-AREA-POINTER,
;   conflicting with its asserted type
;     (OR
;      (SB-ALIEN:ALIEN
;       (*
;        (SB-ALIEN:STRUCT SB-UNIX:FD-SET
;         (SB-UNIX::FDS-BITS (ARRAY (SB-ALIEN:UNSIGNED 64) 16) :OFFSET 0))))
;      NULL).
;   See also:
;     The SBCL Manual, Node "Handling of Types"
;
; caught WARNING:
;   Derived type of
;   (SB-ALIEN-INTERNALS:%SAP-ALIEN SB-C::VAR
;                                  (QUOTE
;                                   #<ALIEN-TYPE (* (:STRUCT SB-UNIX:FD-SET))>))
;   is
;     SB-SYS:SYSTEM-AREA-POINTER,
;   conflicting with its asserted type
;     (OR
;      (SB-ALIEN:ALIEN
;       (*
;        (SB-ALIEN:STRUCT SB-UNIX:FD-SET
;         (SB-UNIX::FDS-BITS (ARRAY (SB-ALIEN:UNSIGNED 64) 16) :OFFSET 0))))
;      NULL).
;   See also:
;     The SBCL Manual, Node "Handling of Types"


; wrote /private/tmp/nix-build-sbcl-stumpwm-22.11.drv-0/source/ioloop-tmp73HU0RPK.fasl
; compilation finished in 0:00:00.067

debugger invoked on a UIOP/LISP-BUILD:COMPILE-FILE-ERROR in thread
#<THREAD tid=259 "main thread" RUNNING {70033E0143}>:
  COMPILE-FILE-ERROR while compiling #<CL-SOURCE-FILE "stumpwm" "ioloop">

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [RETRY                        ] Retry
                                     compiling #<CL-SOURCE-FILE "stumpwm" "ioloop">.
  1: [ACCEPT                       ] Continue, treating
                                     compiling #<CL-SOURCE-FILE "stumpwm" "ioloop">
                                     as having been successful.
  2:                                 Retry ASDF operation.
  3: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  4: [ABORT                        ] Exit debugger, returning to top level.

(UIOP/LISP-BUILD:CHECK-LISP-COMPILE-RESULTS NIL T T "~/asdf-action::format-action/" ((#<ASDF/LISP-ACTION:COMPILE-OP > . #<ASDF/LISP-ACTION:CL-SOURCE-FILE "stumpwm" "ioloop">)))
   error finding frame source: Bogus form-number: the source file has probably
                               changed too much to cope with.
   source: NIL
0]
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   caught 3 WARNING conditions
;   caught 1 STYLE-WARNING condition
;   printed 1 note
* Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
cp: cannot stat 'stumpwm': No such file or directory
```
This is on aarch64-darwin. Obviously counterintuitive to build stumpwm on darwin but I don't have a linux machine on which to try this atm and sbcl 2.4.10 stumpwm does work here so that says at least something, I guess.
