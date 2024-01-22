From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nyxt
Date: Mon, 22 Jan 2024 20:13:11 +0000
Message-ID: <282994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282994
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *nyxt*

### Build log
```
error: builder for '/nix/store/n2894yni0i8y15rpw57lgxr6j8nnyc0p-sbcl-nyxt-3.11.0.drv' failed with exit code 1;
       last 10 log lines:
       >    error finding frame source: Bogus form-number: the source file has probably
       >                                changed too much to cope with.
       >    source: NIL
       > 0]
       > * @nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > mkdir: created directory '/nix/store/xdx4jf61631qxvnywixrn3r37dyl4830-sbcl-nyxt-3.11.0'
       > rm: cannot remove '/nix/store/xdx4jf61631qxvnywixrn3r37dyl4830-sbcl-nyxt-3.11.0/nyxt': No such file or directory
       For full logs, run 'nix log /nix/store/n2894yni0i8y15rpw57lgxr6j8nnyc0p-sbcl-nyxt-3.11.0.drv'.
error: 1 dependencies of derivation '/nix/store/yn7f1djcr48a30w8nb2imjjx1p7dbbw1-nyxt-3.11.0.drv' failed to build
```
`nix log /nix/store/n2894yni0i8y15rpw57lgxr6j8nnyc0p-sbcl-nyxt-3.11.0.drv`:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched
source root is source-patched
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
This is SBCL 2.4.0.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* T
* NIL
* ; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/package.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.005
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/log.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/log-tmpAAURSO1.fasl
; compilation finished in 0:00:00.001
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/nasdf.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/nasdf-tmp5GEXGEG5.fasl
; compilation finished in 0:00:00.012
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/install.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/install-tmpAR3FSGEY.fasl
; compilation finished in 0:00:00.040
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/submodules.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/submodules-tmpJAIDFZTC.fasl
; compilation finished in 0:00:00.004
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/systems.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/systems-tmp8V3J6PE9.fasl
; compilation finished in 0:00:00.017
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/tests.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/tests-tmp9V47YWQF.fasl
; compilation finished in 0:00:00.020
; compiling file "/nix/store/8751vi9z1v2142a59yzw988yq2cac6s1-source-patched/libraries/nasdf/compilation-tests.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/libraries/nasdf/compilation-tests-tmp9BN22RMA.fasl
; compilation finished in 0:00:00.017
#<ASDF/FIND-SYSTEM:DEFINE-OP >
#<ASDF/PLAN:SEQUENTIAL-PLAN {1007600243}>
* WARNING: redefining PERFORM (#<STANDARD-CLASS ASDF/LISP-ACTION:TEST-OP> #<SB-MOP:EQL-SPECIALIZER #<SYSTEM "nyxt/benchmark">>) in DEFMETHOD
WARNING: redefining OUTPUT-FILES (#<STANDARD-CLASS ASDF/LISP-ACTION:COMPILE-OP> #<SB-MOP:EQL-SPECIALIZER #<SYSTEM "nyxt/documentation">>) in DEFMETHOD
WARNING: redefining PERFORM (#<STANDARD-CLASS ASDF/LISP-ACTION:COMPILE-OP> #<SB-MOP:EQL-SPECIALIZER #<SYSTEM "nyxt/documentation">>) in DEFMETHOD
WARNING: redefining PERFORM :AROUND (#<STANDARD-CLASS ASDF/LISP-ACTION:TEST-OP> #<SB-MOP:EQL-SPECIALIZER #<NASDF-TEST-SYSTEM "nyxt/application/tests">>) i
n DEFMETHOD
WARNING: System definition file #P"/nix/store/b00w2z6xcl8ngwnnjm8kqs76zh12a1c1-sbcl-calispel-20170830-git/calispel.asd" contains definition for system "ca
lispel-test". Please only define "calispel" and secondary systems with a name starting with "calispel/" (e.g. "calispel/test") in that file.
WARNING: System definition file #P"/nix/store/qxxazinq2yp4c1rhz5g8n5zv78iy4j5s-sbcl-s-xml-20150608-git/s-xml.asd" contains definition for system "s-xml.te
st". Please only define "s-xml" and secondary systems with a name starting with "s-xml/" (e.g. "s-xml/test") in that file.
WARNING: System definition file #P"/nix/store/qxxazinq2yp4c1rhz5g8n5zv78iy4j5s-sbcl-s-xml-20150608-git/s-xml.asd" contains definition for system "s-xml.ex
amples". Please only define "s-xml" and secondary systems with a name starting with "s-xml/" (e.g. "s-xml/test") in that file.
WARNING: System definition file #P"/nix/store/fks9m7a20nza8lh7v1sssn3pv0d25i51-sbcl-montezuma-20180228-git/montezuma.asd" contains definition for system "
montezuma-tests". Please only define "montezuma" and secondary systems with a name starting with "montezuma/" (e.g. "montezuma/test") in that file.
WARNING: UIOP/VERSION:PARSE-VERSION: "1.1-dev" doesn't follow asdf version numbering convention
WARNING: Invalid :version specifier "1.1-dev" for component "py-configparser" from file #P"/nix/store/l2agf7dml7q95iy22pfxjp2pmsacjkjw-sbcl-py-configparse
WARNING: Invalid :version specifier "1.1-dev" for component "py-configparser" from file #P"/nix/store/l2agf7dml7q95iy22pfxjp2pmsacjkjw-sbcl-py-configparser-20170830-svn/py-configparser.asd", using NIL instead
WARNING: Invalid :version specifier "1.1-dev" for component "py-configparser" from file #P"/nix/store/l2agf7dml7q95iy22pfxjp2pmsacjkjw-sbcl-py-configparser-20170830-svn/py-configparser.asd", using NIL instead

debugger invoked on a ASDF/FIND-COMPONENT:MISSING-DEPENDENCY in thread
#<THREAD tid=442 "main thread" RUNNING {10004B0113}>:
  Component ASDF/USER::SWANK not found, required by #<NASDF-SYSTEM "nyxt">

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [RETRY                        ] Retry loading SWANK.
  1:                                 Retry ASDF operation.
  2: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  3: [ABORT                        ] Exit debugger, returning to top level.

(ASDF/FIND-COMPONENT:RESOLVE-DEPENDENCY-NAME #<NASDF:NASDF-SYSTEM "nyxt"> ASDF/USER::SWANK NIL)
   error finding frame source: Bogus form-number: the source file has probably
                               changed too much to cope with.
   source: NIL
0] 
* @nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
mkdir: created directory '/nix/store/xdx4jf61631qxvnywixrn3r37dyl4830-sbcl-nyxt-3.11.0'
rm: cannot remove '/nix/store/xdx4jf61631qxvnywixrn3r37dyl4830-sbcl-nyxt-3.11.0/nyxt': No such file or directory
```
### Additional context

the error seems to stem from [this line](https://github.com/NixOS/nixpkgs/blob/32a6e224ae9e3cc22556767d7de1f214d0727b0b/pkgs/development/lisp-modules/packages.nix#L510)

### Notify maintainers

@lewo @dariof4

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen2, NixOS, 24.05 (Uakari), 24.05.20240114.dd5621d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sl31dgnpwinzvzhh7ak2rx3h6w7kbb30-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282994
