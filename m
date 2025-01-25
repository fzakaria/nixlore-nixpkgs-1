From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chicken-posix-extras from ugarit
Date: Sat, 25 Jan 2025 21:39:42 +0000
Message-ID: <373347.c2614108122@nixpkgs.nixlore.dev>
In-Reply-To: <373347@nixpkgs.nixlore.dev>
References: <373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373347#issuecomment-2614108122
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy Thanks for the correction, the failure is on `chicken-posix-extras` when building `ugarit` actually:
```
chicken-posix-extras>   '/nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/bin/csi' -bnq -setup-mode -e "(require-library setup-api)" -e "(import setup-api)" -e "(setup-error-handling)" -e "(extension-name-and-version '(\"posix-extras\" \"\"))" -e "(destination-prefix \"/nix/store/285z7sp12sw14mq0x0rk4v730qrdjxh6-chicken-posix-extras-0.1.6\")" -e "(runtime-prefix \"/nix/store/285z7sp12sw14mq0x0rk4v730qrdjxh6-chicken-posix-extras-0.1.6\")" 'posix-extras.setup'
chicken-posix-extras>   '/nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 -inline -local posix-extras.scm -J
chicken-posix-extras> posix-extras.c: In function 'C_makedev':
chicken-posix-extras> posix-extras.c:48:10: error: implicit declaration of function 'makedev'; did you mean 'C_makedev'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
chicken-posix-extras>    48 |   return makedev(maj,min);
chicken-posix-extras>       |          ^~~~~~~
chicken-posix-extras>       |          C_makedev
chicken-posix-extras> In file included from posix-extras.c:11:
chicken-posix-extras> posix-extras.c: In function 'f_718':
chicken-posix-extras> posix-extras.c:43:41: error: implicit declaration of function 'major'; did you mean 'C_major'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
chicken-posix-extras>    43 | #define C_major(d) C_fix((unsigned int) major(C_num_to_unsigned_long(d)))  /* uint64 not avail until 4.6.4 */
chicken-posix-extras>       |                                         ^~~~~
chicken-posix-extras> /nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/include/chicken/chicken.h:1043:56: note: in definition of macro 'C_fix'
chicken-posix-extras>  1043 | #define C_fix(n)                   ((C_word)((C_uword)(n) << C_FIXNUM_SHIFT) | C_FIXNUM_BIT)
chicken-posix-extras>       |                                                        ^
chicken-posix-extras> posix-extras.c:1194:8: note: in expansion of macro 'C_major'
chicken-posix-extras>  1194 | av2[1]=C_major(t2);
chicken-posix-extras>       |        ^~~~~~~
chicken-posix-extras> posix-extras.c: In function 'f_724':
chicken-posix-extras> posix-extras.c:44:41: error: implicit declaration of function 'minor' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
chicken-posix-extras>    44 | #define C_minor(d) C_fix((unsigned int) minor(C_num_to_unsigned_long(d)))
chicken-posix-extras>       |                                         ^~~~~
chicken-posix-extras> /nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/include/chicken/chicken.h:1043:56: note: in definition of macro 'C_fix'
chicken-posix-extras>  1043 | #define C_fix(n)                   ((C_word)((C_uword)(n) << C_FIXNUM_SHIFT) | C_FIXNUM_BIT)
chicken-posix-extras>       |                                                        ^
chicken-posix-extras> posix-extras.c:1852:8: note: in expansion of macro 'C_minor'
chicken-posix-extras>  1852 | av2[1]=C_minor(t2);
chicken-posix-extras>       |        ^~~~~~~
chicken-posix-extras> Error: shell command terminated with non-zero exit status 256: 'gcc' 'posix-extras.c' -o 'posix-extras.o' -c  -fno-strict-aliasing -fwrapv -DHAVE_CHICKEN_CONFIG_H -DC_ENABLE_PTABLES -Os -fomit-frame-pointer -fPIC -DPIC -DC_SHARED -I/nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/include/chicken
chicken-posix-extras> Error: shell command failed with nonzero exit status 256:
chicken-posix-extras>   '/nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 -inline -local posix-extras.scm -J
chicken-posix-extras> Error: shell command terminated with nonzero exit code
chicken-posix-extras> 17920
chicken-posix-extras> "'/nix/store/sjp8jn4vwf0bmy5qa5w9x2dims7pbcqf-chicken-4.13.0/bin/csi' -bnq -setu...
```
