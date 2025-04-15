From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] theft: fix the static build
Date: Tue, 15 Apr 2025 18:54:53 +0000
Message-ID: <398944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398944
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# theft: fix the static build
```
theft: fix the static build
```
## Build info of packages affected directly
### theft

content of theft.out
```
/nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5
├── include
│   ├── greatest.h
│   ├── theft.h
│   └── theft_types.h
└── lib
    ├── libtheft.a
    └── pkgconfig
        └── libtheft.pc

3 directories, 5 files
```
build log of theft
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/s4nnrfi6l28kp6hramrcfhsv17q0bnrf-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation theft-0.4.5: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./scripts/mk_bits_lut
./scripts/mk_bits_lut: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/qi25cvn9j1xyvl9p7lp8nw9wqk5k648r-gawk-5.3.1/bin/awk -f"
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash
mkdir build
gcc -c -o build/theft.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft.c
scripts/mk_bits_lut > build/bits_lut.h
gcc -c -o build/theft_autoshrink.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_autoshrink.c
gcc -c -o build/theft_bloom.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_bloom.c
gcc -c -o build/theft_call.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_call.c
gcc -c -o build/theft_hash.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_hash.c
gcc -c -o build/theft_random.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_random.c
gcc -c -o build/theft_rng.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_rng.c
gcc -c -o build/theft_run.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_run.c
gcc -c -o build/theft_shrink.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_shrink.c
gcc -c -o build/theft_trial.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_trial.c
gcc -c -o build/theft_aux.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_aux.c
gcc -c -o build/theft_aux_builtin.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC src/theft_aux_builtin.c
sed -e 's,@prefix@,/usr/local,g' pc/libtheft.pc.in > build/libtheft.pc
ar -rcs build/libtheft.a build/theft.o build/theft_autoshrink.o build/theft_bloom.o build/theft_call.o build/theft_hash.o build/theft_random.o build/theft_rng.o build/theft_run.o build/theft_shrink.o build/theft_trial.o build/theft_aux.o build/theft_aux_builtin.o 
gcc -c -o build/test_theft.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft.c
gcc -c -o build/test_theft_autoshrink.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_autoshrink.c
gcc -c -o build/test_theft_autoshrink_ll.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_autoshrink_ll.c
gcc -c -o build/test_theft_autoshrink_bulk.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_autoshrink_bulk.c
gcc -c -o build/test_theft_autoshrink_int_array.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_autoshrink_int_array.c
gcc -c -o build/test_theft_aux.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_aux.c
gcc -c -o build/test_theft_bloom.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_bloom.c
gcc -c -o build/test_theft_error.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_error.c
gcc -c -o build/test_theft_prng.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_prng.c
gcc -c -o build/test_theft_integration.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_theft_integration.c
gcc -c -o build/test_char_array.o -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc test/test_char_array.c
gcc -o build/test_theft build/theft.o build/theft_autoshrink.o build/theft_bloom.o build/theft_call.o build/theft_hash.o build/theft_random.o build/theft_rng.o build/theft_run.o build/theft_shrink.o build/theft_trial.o build/theft_aux.o build/theft_aux_builtin.o  build/test_theft.o build/test_theft_autoshrink.o build/test_theft_autoshrink_ll.o build/test_theft_autoshrink_bulk.o build/test_theft_autoshrink_int_array.o build/test_theft_aux.o build/test_theft_bloom.o build/test_theft_error.o build/test_theft_prng.o build/test_theft_integration.o build/test_char_array.o  -std=c99 -g -Wall -Wextra -pedantic -D_POSIX_C_SOURCE=199309L -D_C99_SOURCE -O3 -Iinc -Ivendor -Ibuild -fPIC -Isrc -lm
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash VERBOSE=y test
build/test_theft 

* Suite prng:
........................................................................
........................................................................
........................................................................
........................................................................
...........................
315 tests - 315 passed, 0 failed, 0 skipped (39501763 ticks, 39.502 sec)

* Suite autoshrink:
..........
== PROP 'no duplicates': 50000 trials, seed 0xf2e765bcaa6b53f0
...d

 -- Counter-Example: no duplicates
    Trial 4, Seed 0xf2da9cc7256c1998
    Argument 0:
[0 0 ]
F.......d....

 -- Counter-Example: no duplicates
    Trial 17, Seed 0x42f8ca3bc6af4cde
    Argument 0:
[0 0 ]
F...d..d.dd.

 -- Counter-Example: no duplicates
    Trial 29, Seed 0x6054d3f8faa5f254
    Argument 0:
[169 169 ]
F

 -- Counter-Example: no duplicates
    Trial 30, Seed 0x1ed6c860b0be4103
    Argument 0:
[0 0 0 ]
F.

 -- Counter-Example: no duplicates
    Trial 32, Seed 0x5a259be0f5933474
    Argument 0:
[0 0 0 ]
F
== FAIL 'no duplicates': pass 22, fail 5, skip 0, dup 6
.
== PROP 'not ascending': 50000 trials, seed 0x4c43269874027292


 -- Counter-Example: not ascending
    Trial 0, Seed 0x4c43269874027292
    Argument 0:
[1 3 ]
F.....d.dd.

 -- Counter-Example: not ascending
    Trial 11, Seed 0x07316628a5a299cf
    Argument 0:
[1 2 ]
F...

 -- Counter-Example: not ascending
    Trial 15, Seed 0x99a41fd6e9940e1c
    Argument 0:
[2 7 ]
F...............d..d...........d....d....

 -- Counter-Example: not ascending
    Trial 56, Seed 0xf2483b410a40d286
    Argument 0:
[1 2 ]
Fd....d

 -- Counter-Example: not ascending
    Trial 63, Seed 0x665bfcfc7793fa02
    Argument 0:
[1 2 ]
F
== FAIL 'not ascending': pass 50, fail 5, skip 0, dup 9
.
== PROP 'no dupes with a non-zero value between': 50000 trials, seed 0x75d0bb9685265d38
.......d..d....d..................d....

 -- Counter-Example: no dupes with a non-zero value between
    Trial 39, Seed 0x2bddbabc0c6153b9
    Argument 0:
[0 20 0 20 ]
F............d..................d............

 -- Counter-Example: no dupes with a non-zero value between
    Trial 84, Seed 0x1ad76c68d3645433
    Argument 0:
[0 0 0 0 29 0 29 ]
F.d.........d.........d.....d.(DUP x 10)d..............

 -- Counter-Example: no dupes with a non-zero value between
    Trial 129, Seed 0xa76cf90fd3a1f8a9
    Argument 0:
[0 0 163 1 163 ]
F.....................................................

 -- Counter-Example: no dupes with a non-zero value between
    Trial 189, Seed 0xce7f785cd37a971a
    Argument 0:
[0 0 130 0 130 ]
F...................................................

 -- Counter-Example: no dupes with a non-zero value between
    Trial 243, Seed 0x9b7a1ea6fdfe4871
    Argument 0:
[0 0 0 195 0 195 ]
F
== FAIL 'no dupes with a non-zero value between': pass 220, fail 5, skip 0, dup 20
.
== PROP 'no non-zero numbers followed by their square': 50000 trials, seed 0xab2d59ad082d105b
........dd...d......d...d..........................................d...
.....d.d...d.d................(DUP x 10)d.........(PASS x 100).d.d.dd.d
.d.d.d(DUP x 100)d.

 -- Counter-Example: no non-zero numbers followed by their square
    Trial 970, Seed 0x9f48e89a02c1685a
    Argument 0:
[0 0 0 0 0 2 4 ]
F......................................................................
..............................(PASS x 100)...

 -- Counter-Example: no non-zero numbers followed by their square
    Trial 1414, Seed 0x5b2670be67406f21
    Argument 0:
[0 0 0 0 0 0 1 4 16 ]
F......................................................................
..............................(PASS x 100).d..

 -- Counter-Example: no non-zero numbers followed by their square
    Trial 1848, Seed 0xf8237917f205dc49
    Argument 0:
[1 1 ]
F......................................................................
..............................(PASS x 100)....d..

 -- Counter-Example: no non-zero numbers followed by their square
    Trial 2546, Seed 0x7db14bc65df0d515
    Argument 0:
[0 0 0 1 2 4 ]
F......................................................................
..............................(PASS x 100)..

 -- Counter-Example: no non-zero numbers followed by their square
    Trial 2818, Seed 0x24c12a005ab786a5
    Argument 0:
[11 121 ]
F
== FAIL 'no non-zero numbers followed by their square': pass 2438, fail 5, skip 0, dup 376
.
== PROP 'no sequence of three numbers': 100000 trials, seed 0xb0f1a7cb0671d79a
.......d......d......d.d....................d...d.d.d....d.........d...
.................(DUP x 10)d......................(PASS x 100).d.d.ddd.
dd.d.(DUP x 100)d.......d.......d.....d.......d.....d.....d......d.....
.d......(DUP x 1000)d............

 -- Counter-Example: no sequence of three numbers
    Trial 8510, Seed 0xc3910ea0f1a59f37
    Argument 0:
[0 0 0 0 0 81 82 83 ]
F......................................................................
..............................(PASS x 100)...............

 -- Counter-Example: no sequence of three numbers
    Trial 10445, Seed 0xe4686aa465d71855
    Argument 0:
[121 122 123 ]
F......................................................................
..............................(PASS x 100)...................d.........
...............................d....................

 -- Counter-Example: no sequence of three numbers
    Trial 20302, Seed 0x87d7e34da5397098
    Argument 0:
[0 0 0 0 13 14 15 ]
F......................................................................
..............................(PASS x 100)..................d..........
..........................d...................................d........
..(PASS x 10000).ddd.(DUP x 10000)d.

 -- Counter-Example: no sequence of three numbers
    Trial 69861, Seed 0x2bdfd32598864b90
    Argument 0:
[0 0 0 0 0 0 98 99 100 ]
F......................................................................
..............................(PASS x 100).............................
...................

 -- Counter-Example: no sequence of three numbers
    Trial 77081, Seed 0xc0ddb851e0bd0ab6
    Argument 0:
[2 0 0 0 87 88 89 ]
F
== FAIL 'no sequence of three numbers': pass 58309, fail 5, skip 0, dup 18768
.
== PROP 'not starting with 9': 50000 trials, seed 0xece22fa0de278a2e
.......................................................................
.............................(PASS x 100)..d

 -- Counter-Example: not starting with 9
    Trial 275, Seed 0xbc6f91e0f8549c5c
    Argument 0:
[9, ]
F......................................................................
..............................(PASS x 100).d...d..

 -- Counter-Example: not starting with 9
    Trial 935, Seed 0xb5717c4e1306fb6b
    Argument 0:
[9, ]
F......................................................................
..............................(PASS x 100).

 -- Counter-Example: not starting with 9
    Trial 1039, Seed 0xa42e27fc1798d2d8
    Argument 0:
[9, 1, ]
F.................................................................d....
...............................(PASS x 100).d..

 -- Counter-Example: not starting with 9
    Trial 1354, Seed 0x0868a72e3d012d10
    Argument 0:
[9, 1, ]
F..........................d...........................................
...............................(PASS x 100).

 -- Counter-Example: not starting with 9
    Trial 1479, Seed 0x104990056997f236
    Argument 0:
[9, 3, ]
F
== FAIL 'not starting with 9': pass 1469, fail 5, skip 0, dup 6
.
== PROP 'bulk_random_bits': 1000 trials, seed 0xf515382240ead2a6


 -- Counter-Example: bulk_random_bits
    Trial 0, Seed 0xf515382240ead2a6
    Argument 0:
-- bulk_buf[8]: 
17 

F
== FAIL 'bulk_random_bits': pass 0, fail 1, skip 0, dup 0
.
== PROP 'double_abs_lt1': 100 trials, seed 0x63c6add5dce08ade


 -- Counter-Example: double_abs_lt1
    Trial 0, Seed 0x63c6add5dce08ade
    Argument 0:
1 (0x0000000000000001)

== FAIL 'double_abs_lt1': pass 0, fail 1, skip 0, dup 0
.
18 tests - 18 passed, 0 failed, 0 skipped (160666 ticks, 0.161 sec)

* Suite aux:

== PROP 'a_squared_lte_fixed': 500 trials, seed 0x50ecd6a611380f61


 -- Counter-Example: a_squared_lte_fixed
    Trial 3, Seed 0x2eed26219b6aab36
    Argument 0:
112


 -- Counter-Example: a_squared_lte_fixed
    Trial 5, Seed 0x75046377236d2ee7
    Argument 0:
124


 -- Counter-Example: a_squared_lte_fixed
    Trial 8, Seed 0xd4a658532c0fddf1
    Argument 0:
116


 -- Counter-Example: a_squared_lte_fixed
    Trial 22, Seed 0x15bbbd90ff7e0449
    Argument 0:
-127


 -- Counter-Example: a_squared_lte_fixed
    Trial 31, Seed 0x94cd190064f1f6df
    Argument 0:
122


 -- Counter-Example: a_squared_lte_fixed
    Trial 37, Seed 0x89cbda6cbd2aab62
    Argument 0:
121


 -- Counter-Example: a_squared_lte_fixed
    Trial 39, Seed 0x62711103c4f8448e
    Argument 0:
127


 -- Counter-Example: a_squared_lte_fixed
    Trial 48, Seed 0x19f3080ef2da4d9d
    Argument 0:
113


 -- Counter-Example: a_squared_lte_fixed
    Trial 64, Seed 0x5650148455bd2354
    Argument 0:
120


 -- Counter-Example: a_squared_lte_fixed
    Trial 68, Seed 0xc1fd0e1fe2b43e9e
    Argument 0:
118


 -- Counter-Example: a_squared_lte_fixed
    Trial 96, Seed 0x4fac2acad7fb7d83
    Argument 0:
126


 -- Counter-Example: a_squared_lte_fixed
    Trial 98, Seed 0x673b0844f7f1df0d
    Argument 0:
115


 -- Counter-Example: a_squared_lte_fixed
    Trial 108, Seed 0x663df99f944ff757
    Argument 0:
-120


 -- Counter-Example: a_squared_lte_fixed
    Trial 111, Seed 0xe26156c1945bfe35
    Argument 0:
-127


 -- Counter-Example: a_squared_lte_fixed
    Trial 119, Seed 0x15b3762698aec20d
    Argument 0:
117


 -- Counter-Example: a_squared_lte_fixed
    Trial 126, Seed 0x9157567bc82f79b4
    Argument 0:
-114


 -- Counter-Example: a_squared_lte_fixed
    Trial 136, Seed 0x6654dced68aeff06
    Argument 0:
-125


 -- Counter-Example: a_squared_lte_fixed
    Trial 171, Seed 0xc3764b9c3e2e2159
    Argument 0:
119


 -- Counter-Example: a_squared_lte_fixed
    Trial 176, Seed 0xbb857c4dc97c23c5
    Argument 0:
-128


 -- Counter-Example: a_squared_lte_fixed
    Trial 184, Seed 0xe155048b7b72c161
    Argument 0:
123


 -- Counter-Example: a_squared_lte_fixed
    Trial 198, Seed 0x62aaf2f4bcd32768
    Argument 0:
-128


 -- Counter-Example: a_squared_lte_fixed
    Trial 208, Seed 0xac48010778cc5141
    Argument 0:
-116


 -- Counter-Example: a_squared_lte_fixed
    Trial 214, Seed 0x8fe792c362f418f8
    Argument 0:
115


 -- Counter-Example: a_squared_lte_fixed
    Trial 223, Seed 0x8b167d62124a4b9f
    Argument 0:
122


 -- Counter-Example: a_squared_lte_fixed
    Trial 231, Seed 0x643b1a90feda7c7c
    Argument 0:
-126


 -- Counter-Example: a_squared_lte_fixed
    Trial 232, Seed 0xbc441adb1d25b086
    Argument 0:
-115


 -- Counter-Example: a_squared_lte_fixed
    Trial 274, Seed 0x30ea341409020786
    Argument 0:
-126


 -- Counter-Example: a_squared_lte_fixed
    Trial 276, Seed 0x7b0156b034486af9
    Argument 0:
121


 -- Counter-Example: a_squared_lte_fixed
    Trial 280, Seed 0x883a71377232d375
    Argument 0:
-121


 -- Counter-Example: a_squared_lte_fixed
    Trial 303, Seed 0x532b782819c9804e
    Argument 0:
117


 -- Counter-Example: a_squared_lte_fixed
    Trial 304, Seed 0x0ec8ecfb449ef5fa
    Argument 0:
126


 -- Counter-Example: a_squared_lte_fixed
    Trial 307, Seed 0xf7e9f8c88a650d77
    Argument 0:
116


 -- Counter-Example: a_squared_lte_fixed
    Trial 312, Seed 0x8105ddfb3dc9e162
    Argument 0:
112


 -- Counter-Example: a_squared_lte_fixed
    Trial 320, Seed 0x0ac90c89d3296ec0
    Argument 0:
-122


 -- Counter-Example: a_squared_lte_fixed
    Trial 342, Seed 0xbe7d90dc8e4ccf87
    Argument 0:
118


 -- Counter-Example: a_squared_lte_fixed
    Trial 343, Seed 0x520c107ed06dc044
    Argument 0:
-112


 -- Counter-Example: a_squared_lte_fixed
    Trial 346, Seed 0xf61374aeaedfa8f6
    Argument 0:
123


 -- Counter-Example: a_squared_lte_fixed
    Trial 360, Seed 0x2b6fd44e34f3c43f
    Argument 0:
119


 -- Counter-Example: a_squared_lte_fixed
    Trial 365, Seed 0xd85b2d9cee1db8d9
    Argument 0:
-113


 -- Counter-Example: a_squared_lte_fixed
    Trial 372, Seed 0xfcf6260e050212bc
    Argument 0:
-118


 -- Counter-Example: a_squared_lte_fixed
    Trial 383, Seed 0xfef738368f5eb167
    Argument 0:
124


 -- Counter-Example: a_squared_lte_fixed
    Trial 386, Seed 0xe0fa4bd7e306c85f
    Argument 0:
113


 -- Counter-Example: a_squared_lte_fixed
    Trial 392, Seed 0xe853b41f889acbec
    Argument 0:
-125


 -- Counter-Example: a_squared_lte_fixed
    Trial 400, Seed 0xf6074bd2ff2a802d
    Argument 0:
114


 -- Counter-Example: a_squared_lte_fixed
    Trial 409, Seed 0xf0d46adf3f15d5a5
    Argument 0:
112


 -- Counter-Example: a_squared_lte_fixed
    Trial 416, Seed 0xba71551a9d7693e5
    Argument 0:
127


 -- Counter-Example: a_squared_lte_fixed
    Trial 420, Seed 0xa424c23580ee304c
    Argument 0:
123


 -- Counter-Example: a_squared_lte_fixed
    Trial 423, Seed 0x65cc876533d2beb5
    Argument 0:
112


 -- Counter-Example: a_squared_lte_fixed
    Trial 461, Seed 0xfe3dc4c100bfc284
    Argument 0:
-127


 -- Counter-Example: a_squared_lte_fixed
    Trial 471, Seed 0x2b2339fada4cf03b
    Argument 0:
116


 -- Counter-Example: a_squared_lte_fixed
    Trial 481, Seed 0xe40e0b120bfcfaa8
    Argument 0:
119

== FAIL 'a_squared_lte_fixed': pass 267, fail 51, skip 0, dup 182
.
== PROP 'a_squared_lt_b': 500 trials, seed 0x8b9f2c309c2dee62


 -- Counter-Example: a_squared_lt_b
    Trial 19, Seed 0x426e4124689761a1
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 31, Seed 0x4a53c1f1bddcf3e5
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 38, Seed 0xbca94eb6cc7b48f8
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 52, Seed 0xb73d5a94c809bdd0
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 57, Seed 0x1f07e9dd2a443a64
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 70, Seed 0x77b1ce01cc4d2c02
    Argument 0:
6
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 82, Seed 0x19cfe8028a6564f8
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 87, Seed 0x537693b70fed2188
    Argument 0:
8
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 88, Seed 0x5ecac9539c42eb93
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 93, Seed 0x940fbd27ee8920ca
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 99, Seed 0xf639ee33a99fdd60
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 100, Seed 0xe590afa7d9f76988
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 101, Seed 0xe6fa02eb6bd94bfe
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 102, Seed 0xe34022f47a1dafcb
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 106, Seed 0x194e66fea1e787dc
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 109, Seed 0x9d30a328830fa8e3
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 119, Seed 0xd3bdf75222cac0e6
    Argument 0:
5
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 120, Seed 0xc8554453888a09fd
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 128, Seed 0x8445301ce4164a7c
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 134, Seed 0x32d008b48d2cb208
    Argument 0:
2
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 136, Seed 0x6e05cedad52706f4
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 137, Seed 0xaf990cbb71dcc0f4
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 143, Seed 0x9af7254aaf4a2ca3
    Argument 0:
2
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 146, Seed 0xc919bcf3976fbe4c
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 151, Seed 0x5347b3de9bfc4af0
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 165, Seed 0x0087dacb401dbff4
    Argument 0:
16
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 185, Seed 0xaeeff44fb4d0cc19
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 187, Seed 0x66837c9ed35e79e9
    Argument 0:
19
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 192, Seed 0x59838108914fac0b
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 203, Seed 0x89287d05b8906d07
    Argument 0:
3
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 217, Seed 0x13b474968bbfd703
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 249, Seed 0x41aafa71a97e080e
    Argument 0:
7
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 255, Seed 0x27e2e99ad0b8a09d
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 262, Seed 0xc32d276b846d654c
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 263, Seed 0x50943909ea3390fe
    Argument 0:
5
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 273, Seed 0x4f8e45731fe244d8
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 281, Seed 0xb20f49ee13f89448
    Argument 0:
2
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 287, Seed 0x3bfce385a4738d1c
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 293, Seed 0x9c7b99d6d9cd168a
    Argument 0:
4
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 295, Seed 0x05c659c034b9defb
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 296, Seed 0x04f7a450fa97fbc6
    Argument 0:
2
    Argument 1:
2


 -- Counter-Example: a_squared_lt_b
    Trial 297, Seed 0x284a6368e4a1a05a
    Argument 0:
4
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 300, Seed 0x4a9801c18b31b3f1
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 327, Seed 0xf93a21f633eb8d7c
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 328, Seed 0xaa165367eedecf3d
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 340, Seed 0xb53a9db3c352f6d9
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 348, Seed 0xe4fdeed5f3063119
    Argument 0:
4
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 352, Seed 0xcaac51e5ed33def0
    Argument 0:
9
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 356, Seed 0x40915202dde5011d
    Argument 0:
3
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 358, Seed 0xf511ed257a00eff1
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 362, Seed 0x542729b9f7de57c2
    Argument 0:
3
    Argument 1:
4


 -- Counter-Example: a_squared_lt_b
    Trial 369, Seed 0x35d66018d46063e4
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 378, Seed 0xea983fcfd8bb8966
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 382, Seed 0x1da30e0632ef477f
    Argument 0:
3
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 384, Seed 0xe61678ff8e7afc86
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 386, Seed 0xbc3fa716f0a31c8e
    Argument 0:
6
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 392, Seed 0x11559eef88f25fd0
    Argument 0:
4
    Argument 1:
2


 -- Counter-Example: a_squared_lt_b
    Trial 399, Seed 0x4f5c551e0cb8f4d2
    Argument 0:
2
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 400, Seed 0x66ac99e945bc9ba4
    Argument 0:
2
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 413, Seed 0xd67a3338002b131e
    Argument 0:
6
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 423, Seed 0x31be1ed59ba8fed9
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 430, Seed 0xa59beb2767f1d4ec
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 435, Seed 0xc104b82ff9c45118
    Argument 0:
2
    Argument 1:
1


 -- Counter-Example: a_squared_lt_b
    Trial 437, Seed 0x34b8c32503867ab0
    Argument 0:
3
    Argument 1:
2


 -- Counter-Example: a_squared_lt_b
    Trial 439, Seed 0xe0ea48251349b7c8
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 440, Seed 0x960b2bdd4fc4bb47
    Argument 0:
6
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 446, Seed 0xce762ad10c493022
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 449, Seed 0x77aeba1ab6f4e470
    Argument 0:
5
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 460, Seed 0x5bba9d35fdc5f36f
    Argument 0:
4
    Argument 1:
2


 -- Counter-Example: a_squared_lt_b
    Trial 462, Seed 0x6e775598534e8024
    Argument 0:
5
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 464, Seed 0xaf1daca4ef37cdc4
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 472, Seed 0x5f47cc7d7d37d256
    Argument 0:
1
    Argument 1:
0


 -- Counter-Example: a_squared_lt_b
    Trial 495, Seed 0x204713524c1c2095
    Argument 0:
6
    Argument 1:
0

== FAIL 'a_squared_lt_b': pass 427, fail 73, skip 0, dup 0
.
== PROP 'pass_autoscaling': 1000000 trials, seed 0x00a600d64b175eed
.........................d.............................................
..............................(PASS x 100).dd..dddd.ddd.(DUP x 10)d...d
..d.d.d.d..d..d.d.(DUP x 100)d..........d.........d.........d.......d..
......d.......d.......d......d........(DUP x 1000)d.........
(PASS x 10000).d.dd.d.ddd.d(DUP x 10000)d..d..d.dd.ddd.d(DUP x 100000)d
.ddddddd
== PASS 'pass_autoscaling': pass 136439, fail 0, skip 0, dup 863561
.
== PROP 'get_hook_env': 1 trials, seed 0x00a600d64b175eed
.
== PASS 'get_hook_env': pass 1, fail 0, skip 0, dup 0
.-- Seed 0x73fd1dbdc5372b2f
821
.
5 tests - 5 passed, 0 failed, 0 skipped (1328017 ticks, 1.328 sec)

* Suite bloom:
...
3 tests - 3 passed, 0 failed, 0 skipped (22146 ticks, 0.022 sec)

* Suite error:

== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
ssssssssss
== PASS '(anonymous)': pass 0, fail 0, skip 10, dup 0
.
== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
E.
== PROP '(anonymous)': 1000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......

 -- Counter-Example: 
    Trial 52, Seed 0xca6cbbfb5d92b3e1
Fsd...d......d.....d..d.d...d.d.(DUP x 100)d......d.ddddddd
== FAIL '(anonymous)': pass 63, fail 1, skip 1, dup 935
.
== PROP '(anonymous)': 1000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......E.
== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
ssssssssss
== PASS '(anonymous)': pass 0, fail 0, skip 10, dup 0
.
== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
E.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........................................E...
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......

 -- Counter-Example: 
    Trial 52, Seed 0xca6cbbfb5d92b3e1
F..d......d....d...d.....d.d....d.d(DUP x 100)d...dddddddd(DUP x 1000)d
dddddddd.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......E.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......E.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......E.
== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
ssssssssss
== PASS '(anonymous)': pass 0, fail 0, skip 10, dup 0
.
== PROP '(anonymous)': 10 trials, seed 0x00a600d64b175eed
E.
== PROP '(anonymous)': 1000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d.......E.
== PROP '(anonymous)': 10000 trials, seed 0x00a600d64b175eed
..........d.d.......d.d.dd.d...d.dd..(DUP x 10)d........
== PROP '(anonymous)': 1 trials, seed 0x00a600d64b175eed


 -- Counter-Example: 
    Trial 0, Seed 0x00a600d64b175eed
Warning: Failed property passed when re-run.
.
20 tests - 20 passed, 0 failed, 0 skipped (17946 ticks, 0.018 sec)

* Suite integration:

== PROP 'generated_unsigned_ints_are_positive': 100 trials, seed 0x00a600d64b175eed
.......................................................................
.............................
== PASS 'generated_unsigned_ints_are_positive': pass 100, fail 0, skip 0, dup 0
.
== PROP 'generated_int_list_with_cons_is_longer': 100 trials, seed 0x00a600d64b175eed
.....d.d.d.d..d.d..............d..d.......d..d..............(DUP x 10)d
...............................
== PASS 'generated_int_list_with_cons_is_longer': pass 81, fail 0, skip 0, dup 19
.
== PROP 'generated_int_list_does_not_repeat_values': 1000 trials, seed 0x0000000000003039
..

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 159, Seed 0x1770eede9d50d87d
    Argument 0:
(0 0)
f.

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 264, Seed 0x0d99217558041ab9
    Argument 0:
(0 1 0)
f...

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 578, Seed 0x7e637cb1544330d3
    Argument 0:
(1 1)
f.

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 611, Seed 0x2adb9b0d2d0c29a2
    Argument 0:
(0 0 0 0)
f.

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 723, Seed 0xab7fe9316fb9e234
    Argument 0:
(2 0 2)
f..

 -- Counter-Example: generated_int_list_does_not_repeat_values
    Trial 931, Seed 0x1499caf096bf205c
    Argument 0:
(1 0 0)
f
== FAIL 'generated_int_list_does_not_repeat_values': pass 722, fail 6, skip 0, dup 272
.
== PROP 'two_generated_lists_do_not_match': 10000 trials, seed 0x0000000067fcf222


 -- Counter-Example: two_generated_lists_do_not_match
    Trial 0, Seed 0x0000000067fcf222
    Argument 0:
()
    Argument 1:
()
........................................................................
.......

 -- Counter-Example: two_generated_lists_do_not_match
    Trial 7802, Seed 0xe8f1df1bc15e3693
    Argument 0:
(367)
    Argument 1:
(367)
.............

 -- Counter-Example: two_generated_lists_do_not_match
    Trial 9142, Seed 0xd5feaf12673cec50
    Argument 0:
(905)
    Argument 1:
(905)
........
== FAIL 'two_generated_lists_do_not_match': pass 9148, fail 3, skip 0, dup 849
.
== PROP 'always_seeds_must_be_run': 1000 trials, seed 0x000000000600dd06
.

 -- Counter-Example: always_seeds_must_be_run
    Trial 6, Seed 0x1a71c8b8ee0b1475
    Argument 0:
(0 0)
.

 -- Counter-Example: always_seeds_must_be_run
    Trial 185, Seed 0x87cf9d247d956d54
    Argument 0:
(0 0 0)


 -- Counter-Example: always_seeds_must_be_run
    Trial 199, Seed 0xc0691bd0e8e1e067
    Argument 0:
(1 1)
.

 -- Counter-Example: always_seeds_must_be_run
    Trial 212, Seed 0xe48eb929d213bb7b
    Argument 0:
(3 3)


 -- Counter-Example: always_seeds_must_be_run
    Trial 259, Seed 0x4ac2531b4b8598bd
    Argument 0:
(0 1 0)


 -- Counter-Example: always_seeds_must_be_run
    Trial 288, Seed 0x05212db2a474b7fe
    Argument 0:
(6 6)
...

 -- Counter-Example: always_seeds_must_be_run
    Trial 531, Seed 0x7fff376f9cfdfa60
    Argument 0:
(2 2)


 -- Counter-Example: always_seeds_must_be_run
    Trial 540, Seed 0x87601186810a7499
    Argument 0:
(0 1 1)


 -- Counter-Example: always_seeds_must_be_run
    Trial 598, Seed 0x159736bab651c302
    Argument 0:
(1 0 0)
.

 -- Counter-Example: always_seeds_must_be_run
    Trial 614, Seed 0x63344c9668b20b80
    Argument 0:
(1 3 3)
.

 -- Counter-Example: always_seeds_must_be_run
    Trial 702, Seed 0x00ade616b382deb8
    Argument 0:
(1 1 1 1)
..

 -- Counter-Example: always_seeds_must_be_run
    Trial 973, Seed 0xd49510e0e5ebc5a0
    Argument 0:
(3 2 3)

== FAIL 'always_seeds_must_be_run': pass 696, fail 12, skip 0, dup 292
.
== PROP '(anonymous)': 100 trials, seed 0x00a600d64b175eed


 -- Counter-Example: 
    Trial 0, Seed 0x00a600d64b175eed
F

 -- Counter-Example: 
    Trial 1, Seed 0x8f7de87f8d2d5692
Fdddddddddd(DUP x 10)ddddddddd.
== PROP '(anonymous)': 100 trials, seed 0x000000000f005ba1
.
== PROP '(anonymous)': 100 trials, seed 0x00a600d64b175eed
...
== PROP '(anonymous)': 1 trials, seed 0x00a600d64b175eed
shrink_pre: trial 0, seed a600d64b175eed
    shrink_count 0, succ 0, fail 0
    BEFORE: 442150180
shrink_post: trial 0, seed a600d64b175eed
    shrink_count 1, succ 0, fail 0
    AFTER: 331612635, done? 0
shrink_pre: trial 0, seed a600d64b175eed
    shrink_count 1, succ 1, fail 0
    BEFORE: 331612635
shrink_post: trial 0, seed a600d64b175eed
    shrink_count 2, succ 1, fail 0
    AFTER: 248709477, done? 0
shrink_pre: trial 0, seed a600d64b175eed
    shrink_count 2, succ 2, fail 0
    BEFORE: 248709477
shrink_post: trial 0, seed a600d64b175eed
    shrink_count 3, succ 2, fail 0
    AFTER: 186532108, done? 0
shrink_pre: trial 0, seed a600d64b175eed
    shrink_count 3, succ 3, fail 0
    BEFORE: 186532108


 -- Counter-Example: 
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
186532108
F
== FAIL '(anonymous)': pass 0, fail 1, skip 0, dup 0
.
== PROP '(anonymous)': 1 trials, seed 0x00a600d64b175eed
Saving local minimum 12346 after 3457 shrinks (succ 1745, fail 1711) -- 0x45e500
Saving local minimum 12346 after 3460 shrinks (succ 1745, fail 1713) -- 0x45e500


 -- Counter-Example: 
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
12346

== FAIL '(anonymous)': pass 0, fail 1, skip 0, dup 0
.
== PROP 'repeat_local_minimum_once': 1000 trials, seed 0x0000000000003039


 -- Counter-Example: repeat_local_minimum_once
    Trial 159, Seed 0x1770eede9d50d87d
    Argument 0:
(0 0)

== FAIL 'repeat_local_minimum_once': pass 115, fail 1, skip 0, dup 44
.
== PROP 'repeat_first_successful_shrink_once_then_halt': 1000 trials, seed 0x0000000000003039


 -- Counter-Example: repeat_first_successful_shrink_once_then_halt
    Trial 159, Seed 0x1770eede9d50d87d
    Argument 0:
(0 0)

== FAIL 'repeat_first_successful_shrink_once_then_halt': pass 115, fail 1, skip 0, dup 44
.
== PROP 'shrink_crash': 1000 trials, seed 0x00a600d64b175eed


 -- Counter-Example: shrink_crash
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
10

== FAIL 'shrink_crash': pass 0, fail 1, skip 0, dup 0
.
== PROP 'shrink_infinite_loop': 1000 trials, seed 0x00a600d64b175eed


 -- Counter-Example: shrink_infinite_loop
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
10

== FAIL 'shrink_infinite_loop': pass 0, fail 1, skip 0, dup 0
.
== PROP 'shrink_abort_immediately_to_stress_forking__slow': 1000 trials, seed 0x00a600d64b175eed


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 1, Seed 0x9204e989b472b82d
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 2, Seed 0xa6c8129d018535b0
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 3, Seed 0xcbe3600d94d6b1b8
    Argument 0:
2


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 4, Seed 0xc8ea129f2d44deaf
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 5, Seed 0x94afa3559ddcf0f5
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 6, Seed 0x5f461554054584f7
    Argument 0:
2


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 7, Seed 0xe121ee389bb1924e
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 8, Seed 0x2204a343a5f5f57a
    Argument 0:
3


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 9, Seed 0x0ddfc3ab83c12c8c
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 10, Seed 0xc01ffc6d42d8604b
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 11, Seed 0xbfa9875bc527a3df
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 12, Seed 0xa8198649b43a496a
    Argument 0:
6


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 13, Seed 0x839b1f234a2ceae7
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 14, Seed 0x56de0579d05ea380
    Argument 0:
2


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 15, Seed 0x62db07445f188539
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 16, Seed 0xb255757358f3a1dd
    Argument 0:
9


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 17, Seed 0xc0841c441ccfa90d
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 18, Seed 0xe4864a742abe008a
    Argument 0:
13


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 19, Seed 0xeccd5e1bd44fc77f
    Argument 0:
3


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 20, Seed 0xe467118dbbb8586f
    Argument 0:
0


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 21, Seed 0xef796b43fb9d4579
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 22, Seed 0x625a81646495833a
    Argument 0:
1


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 23, Seed 0x280f5c82e061a598
    Argument 0:
11


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 24, Seed 0x1f0fd66211e8c45d
    Argument 0:
2


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 25, Seed 0x9d3e4c10622f16b2
    Argument 0:
2


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 26, Seed 0x36a4ece296e27624
    Argument 0:
20


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 27, Seed 0x7ecaa968ab8ba56e
    Argument 0:
12


 -- Counter-Example: shrink_abort_immediately_to_stress_forking__slow
    Trial 28, Seed 0x5d59693c47f68ff0
    Argument 0:
10

== FAIL 'shrink_abort_immediately_to_stress_forking__slow': pass 0, fail 29, skip 0, dup 0
.
== PROP 'shrink_and_SIGUSR1_on_timeout': 1 trials, seed 0x00a600d64b175eed
.
== PASS 'shrink_and_SIGUSR1_on_timeout': pass 1, fail 0, skip 0, dup 0
.
== PROP 'shrink_and_SIGUSR1_on_timeout_then_SIGKILL': 1 trials, seed 0x00a600d64b175eed


 -- Counter-Example: shrink_and_SIGUSR1_on_timeout_then_SIGKILL
    Trial 0, Seed 0x00a600d64b175eed
    Argument 0:
0
F
== FAIL 'shrink_and_SIGUSR1_on_timeout_then_SIGKILL': pass 0, fail 1, skip 0, dup 0
.
== PROP 'forking_hook': 1 trials, seed 0x00a600d64b175eed
.
== PASS 'forking_hook': pass 1, fail 0, skip 0, dup 0
.
== PROP 'forking_privilege_drop_cpu_limit__slow': 1000 trials, seed 0x05d7922b02bbfe59
Checking for excess CPU usage with depth 275...
Checking for excess CPU usage with depth 185...
Checking for excess CPU usage with depth 68...
Checking for excess CPU usage with depth 29...
Checking for excess CPU usage with depth 3...
Checking for excess CPU usage with depth 44...
Checking for excess CPU usage with depth 0...
Checking for excess CPU usage with depth 0...
Checking for excess CPU usage with depth 32...
Checking for excess CPU usage with depth 25...
Checking for excess CPU usage with depth 15...
Checking for excess CPU usage with depth 1...
Checking for excess CPU usage with depth 2...
Checking for excess CPU usage with depth 16...
Checking for excess CPU usage with depth 8...
Checking for excess CPU usage with depth 7...
Checking for excess CPU usage with depth 4...
Checking for excess CPU usage with depth 9...
Checking for excess CPU usage with depth 8...
Checking for excess CPU usage with depth 18...
Checking for excess CPU usage with depth 33...
Checking for excess CPU usage with depth 19...
Checking for excess CPU usage with depth 22...
Checking for excess CPU usage with depth 17...
Checking for excess CPU usage with depth 36...
Checking for excess CPU usage with depth 13...
Checking for excess CPU usage with depth 5...
Checking for excess CPU usage with depth 28...
Checking for excess CPU usage with depth 42...
Checking for excess CPU usage with depth 12...
Checking for excess CPU usage with depth 24...
Checking for excess CPU usage with depth 31...
Checking for excess CPU usage with depth 10...
Checking for excess CPU usage with depth 58...
Checking for excess CPU usage with depth 14...
Checking for excess CPU usage with depth 50...
Checking for excess CPU usage with depth 30...
Checking for excess CPU usage with depth 11...
Checking for excess CPU usage with depth 46...
Checking for excess CPU usage with depth 54...


 -- Counter-Example: forking_privilege_drop_cpu_limit__slow
    Trial 0, Seed 0x05d7922b02bbfe59
    Argument 0:
68
F
== FAIL 'forking_privilege_drop_cpu_limit__slow': pass 0, fail 1, skip 0, dup 0
.
== PROP 'repeat_with_verbose_set_after_shrinking': 100 trials, seed 0x00a600d64b175eed
.Failing: 434862128244524207 is odd
Failing: 434862128244524207 is odd
Failing: 108715532061131051 is odd
Failing: 13589441507641381 is odd
Failing: 13585042383046693 is odd
Failing: 9464239790829071 is odd
Failing: 9459841743530507 is odd
Failing: 1182480217941313 is odd
Failing: 38558611539265 is odd
Failing: 2674524656681 is odd
Failing: 2639292367881 is odd
Failing: 302830126089 is odd
Failing: 37853765761 is odd
Failing: 2151719041 is odd
Failing: 1241594337 is odd
Failing: 337399929 is odd
Failing: 524337 is odd
Failing: 114217 is odd
Failing: 48011 is odd
Failing: 2989 is odd
Failing: 1667 is odd
Failing: 1643 is odd
Failing: 373 is odd
Failing: 67 is odd
Failing: 5 is odd
Failing: 1 is odd


 -- Counter-Example: repeat_with_verbose_set_after_shrinking
    Trial 1, Seed 0xfa80e89152fd335e
    Argument 0:
1
Failing: 1 is odd

== FAIL 'repeat_with_verbose_set_after_shrinking': pass 1, fail 1, skip 0, dup 0
.
== PROP 'expected_seed_should_be_used_first': 1 trials, seed 0x15a600d64b175eed
.
== PASS 'expected_seed_should_be_used_first': pass 1, fail 0, skip 0, dup 0
.
== PROP 'trial_post_hook_gets_correct_args': 100 trials, seed 0x7cab662816aee58b


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 0, Seed 0x7cab662816aee58b
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 2, Seed 0x68d6fd21b5a8f2ae
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 3, Seed 0xe3b6bb9dc6dd30a7
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 4, Seed 0x07ae7c84452c0251
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 5, Seed 0x85fc79b32b4c2cfd
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 11, Seed 0x0256173a4902cf66
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 13, Seed 0xf87818e6833d2feb
    Argument 0:
19


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 15, Seed 0x35dadc0f4445c3b2
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 17, Seed 0x64a2c9563b86efb5
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 20, Seed 0x73efbb921a8c7975
    Argument 0:
17


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 21, Seed 0xb581fa01d2427191
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 23, Seed 0x8fb74535aa11ed98
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 25, Seed 0x81c2ad49a380de61
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 28, Seed 0x676d42d055250e81
    Argument 0:
7


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 30, Seed 0x39e14cac5fcdb7d1
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 31, Seed 0xc412ac2292832636
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 33, Seed 0x2ef776ff49bdb86a
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 41, Seed 0x8b239a4377a5dfb6
    Argument 0:
39


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 42, Seed 0x8c786bc5e615dd4e
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 45, Seed 0xaae11f688765a752
    Argument 0:
7


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 48, Seed 0xea46e6aa431f8645
    Argument 0:
55


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 50, Seed 0x04aedab66387795c
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 52, Seed 0x81e9c843ca951a5e
    Argument 0:
9


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 54, Seed 0x9cbdcee73c80ff50
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 57, Seed 0x84f6258fe1424c4d
    Argument 0:
57


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 60, Seed 0x469263e3d295350b
    Argument 0:
11


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 62, Seed 0xa84b0955a1a1a8ac
    Argument 0:
7


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 63, Seed 0xe822713aa062920a
    Argument 0:
53


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 67, Seed 0x8b6d5dc1d3984869
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 68, Seed 0xeb19786cc4bbcfbc
    Argument 0:
11


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 69, Seed 0x6a35c1c10bb66b73
    Argument 0:
15


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 71, Seed 0x48d52682f4700bb2
    Argument 0:
1


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 72, Seed 0xc66f1da3f37848d4
    Argument 0:
7


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 75, Seed 0xa1090ef23ca0d7f8
    Argument 0:
3


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 76, Seed 0x4b63cda3179f464e
    Argument 0:
21


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 77, Seed 0x2f4f57517fbe29bb
    Argument 0:
9


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 80, Seed 0x8ee4c315db050ad4
    Argument 0:
13


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 81, Seed 0x8c9e5f976e46210c
    Argument 0:
13


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 82, Seed 0x788d5fe46e2c7d99
    Argument 0:
9


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 83, Seed 0x5ab07de090305df2
    Argument 0:
5


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 84, Seed 0x6eae5cf9a32c3be4
    Argument 0:
23


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 85, Seed 0xd8d900f01ba06e46
    Argument 0:
67


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 86, Seed 0x9c7caac21f49b89c
    Argument 0:
83


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 90, Seed 0x2d97dc2769da8b5a
    Argument 0:
177


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 94, Seed 0xebe851e98308d190
    Argument 0:
103


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 96, Seed 0xdd4e61aa82aef8c4
    Argument 0:
119


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 97, Seed 0x5d61a546cf090d32
    Argument 0:
115


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 98, Seed 0x54375684c51d3459
    Argument 0:
25


 -- Counter-Example: trial_post_hook_gets_correct_args
    Trial 99, Seed 0xa1b0b3d1d38ef16b
    Argument 0:
27

== FAIL 'trial_post_hook_gets_correct_args': pass 49, fail 49, skip 0, dup 2
.
== PROP 'free_callback_should_be_optional': 1000 trials, seed 0x2db4778a7ffea8f1
...

 -- Counter-Example: free_callback_should_be_optional
    Trial 3, Seed 0xc76ef28edd787616
    Argument 0:
0
F

 -- Counter-Example: free_callback_should_be_optional
    Trial 4, Seed 0x7f57d364f5dee668
    Argument 0:
0
F....

 -- Counter-Example: free_callback_should_be_optional
    Trial 9, Seed 0xda70937015c3b14b
    Argument 0:
65
F...................

 -- Counter-Example: free_callback_should_be_optional
    Trial 29, Seed 0xc43710a09c04adb4
    Argument 0:
13
F..........

 -- Counter-Example: free_callback_should_be_optional
    Trial 40, Seed 0xe8f0eafb6e115d81
    Argument 0:
195
F.

 -- Counter-Example: free_callback_should_be_optional
    Trial 42, Seed 0xb5b296beb475c2da
    Argument 0:
52
F............

 -- Counter-Example: free_callback_should_be_optional
    Trial 55, Seed 0x17cbfd098419b92a
    Argument 0:
273
F...

 -- Counter-Example: free_callback_should_be_optional
    Trial 59, Seed 0x708c50d29e661d44
    Argument 0:
78
F..

 -- Counter-Example: free_callback_should_be_optional
    Trial 62, Seed 0xa37e3364026749da
    Argument 0:
117
F.............................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 108, Seed 0xeee59f220f3a400e
    Argument 0:
208
F...................

 -- Counter-Example: free_callback_should_be_optional
    Trial 128, Seed 0x1a8959f7fadfb1de
    Argument 0:
169
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 134, Seed 0x1f8eff76c13a5493
    Argument 0:
156
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 140, Seed 0xc5e9e5ed98ff5ff6
    Argument 0:
338
F..........

 -- Counter-Example: free_callback_should_be_optional
    Trial 151, Seed 0x1c7467928818e09c
    Argument 0:
247
F......................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 190, Seed 0x4edb6e4d7ac2e5e0
    Argument 0:
455
F..

 -- Counter-Example: free_callback_should_be_optional
    Trial 193, Seed 0xd4446c85787b49db
    Argument 0:
546
F...............................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 241, Seed 0xce12aa88f75facca
    Argument 0:
299
F..................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 276, Seed 0xc04428b5990436bf
    Argument 0:
143
F......

 -- Counter-Example: free_callback_should_be_optional
    Trial 283, Seed 0x8c364c606e3bfe59
    Argument 0:
1157
F................

 -- Counter-Example: free_callback_should_be_optional
    Trial 300, Seed 0x26b30bec51d65e02
    Argument 0:
832
F........................

 -- Counter-Example: free_callback_should_be_optional
    Trial 325, Seed 0xe0b91ff9338c8500
    Argument 0:
819
F......................................................................
...................

 -- Counter-Example: free_callback_should_be_optional
    Trial 415, Seed 0xfacbb77742b149da
    Argument 0:
923
F....

 -- Counter-Example: free_callback_should_be_optional
    Trial 420, Seed 0xebf9f8a29b3045f1
    Argument 0:
312
F......

 -- Counter-Example: free_callback_should_be_optional
    Trial 427, Seed 0xfaf6cb0470e3f559
    Argument 0:
533
F.......................

 -- Counter-Example: free_callback_should_be_optional
    Trial 451, Seed 0x7ab7c5cde13c87d5
    Argument 0:
1287
F...

 -- Counter-Example: free_callback_should_be_optional
    Trial 455, Seed 0x0ffcee0f83ab5487
    Argument 0:
936
F

 -- Counter-Example: free_callback_should_be_optional
    Trial 456, Seed 0x2a1e77f743ade8eb
    Argument 0:
897
F......................

 -- Counter-Example: free_callback_should_be_optional
    Trial 479, Seed 0x65a121468c90b7bd
    Argument 0:
637
F...........

 -- Counter-Example: free_callback_should_be_optional
    Trial 491, Seed 0x0268ac2726bdbdea
    Argument 0:
481
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 497, Seed 0xac7eefa34974a8a8
    Argument 0:
663
F..

 -- Counter-Example: free_callback_should_be_optional
    Trial 500, Seed 0x939b4957e81c007f
    Argument 0:
1014
F..........

 -- Counter-Example: free_callback_should_be_optional
    Trial 511, Seed 0xb56b556f0a0c6769
    Argument 0:
2080
F.

 -- Counter-Example: free_callback_should_be_optional
    Trial 513, Seed 0x8b285be7f845a856
    Argument 0:
1118
F............

 -- Counter-Example: free_callback_should_be_optional
    Trial 526, Seed 0xb442b7933654630b
    Argument 0:
1391
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 532, Seed 0xa4f345d1c4228f7d
    Argument 0:
1430
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 538, Seed 0x410f5d5f9661ab6e
    Argument 0:
1924
F...

 -- Counter-Example: free_callback_should_be_optional
    Trial 542, Seed 0x61f75afb7e6ede2b
    Argument 0:
442
F.................

 -- Counter-Example: free_callback_should_be_optional
    Trial 560, Seed 0x7f1ebae32471fad2
    Argument 0:
1079
F..

 -- Counter-Example: free_callback_should_be_optional
    Trial 563, Seed 0x4968688813b5c83f
    Argument 0:
1703
F...

 -- Counter-Example: free_callback_should_be_optional
    Trial 567, Seed 0xb08047ee5c33925d
    Argument 0:
598
F...........

 -- Counter-Example: free_callback_should_be_optional
    Trial 579, Seed 0xe3f26e235782f917
    Argument 0:
1053
F...........

 -- Counter-Example: free_callback_should_be_optional
    Trial 591, Seed 0xa7819ffc5bb1f057
    Argument 0:
1144
F..........................................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 650, Seed 0x91b6e18ccae60478
    Argument 0:
1612
F....................

 -- Counter-Example: free_callback_should_be_optional
    Trial 671, Seed 0x43ca9c88bfecaac2
    Argument 0:
2743
F.......................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 711, Seed 0xf489931563b6b403
    Argument 0:
2002
F.............................

 -- Counter-Example: free_callback_should_be_optional
    Trial 741, Seed 0x03ec2a380cb034a6
    Argument 0:
180258
F....................

 -- Counter-Example: free_callback_should_be_optional
    Trial 762, Seed 0x921528dd27213a69
    Argument 0:
4225
F......................

 -- Counter-Example: free_callback_should_be_optional
    Trial 785, Seed 0x6a766e2475c36a66
    Argument 0:
2457
F..........................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 828, Seed 0xe46485817ce15dcd
    Argument 0:
1573
F.............................

 -- Counter-Example: free_callback_should_be_optional
    Trial 858, Seed 0x7dec2979daa26bf6
    Argument 0:
1404
F..

 -- Counter-Example: free_callback_should_be_optional
    Trial 861, Seed 0x6bb51536ce7c1748
    Argument 0:
2288
F.......

 -- Counter-Example: free_callback_should_be_optional
    Trial 869, Seed 0xfb1e883f93949303
    Argument 0:
2821
F.....

 -- Counter-Example: free_callback_should_be_optional
    Trial 875, Seed 0xd0c8738725c4279b
    Argument 0:
1729
F.................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 909, Seed 0x403e8a914e9610e6
    Argument 0:
1511075839
F.............................................

 -- Counter-Example: free_callback_should_be_optional
    Trial 955, Seed 0x457674ad8023046e
    Argument 0:
1443
F..................

 -- Counter-Example: free_callback_should_be_optional
    Trial 974, Seed 0xaf702a38806418fd
    Argument 0:
6292
F...............

 -- Counter-Example: free_callback_should_be_optional
    Trial 990, Seed 0xb498fd2536fcbadf
    Argument 0:
1274
F.........
== FAIL 'free_callback_should_be_optional': pass 943, fail 57, skip 0, dup 0
.
23 tests - 23 passed, 0 failed, 0 skipped (156059 ticks, 0.156 sec)

* Suite char_array:

== PROP 'char_fail_shrinkage': 1 trials, seed 0x047aa35857a093d2


 -- Counter-Example: char_fail_shrinkage
    Trial 0, Seed 0x047aa35857a093d2
    Argument 0:
0000: 01                                              .

F
== FAIL 'char_fail_shrinkage': pass 0, fail 1, skip 0, dup 0
.
1 test - 1 passed, 0 failed, 0 skipped (511 ticks, 0.001 sec)

Total: 385 tests (41187222 ticks, 41.187 sec), 3000333961 assertions
Pass: 385, fail: 0, skip: 0.
checkPhase completed in 1 minutes 33 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash PREFIX=\$\(out\) install
install -d /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/lib/
install -c build/libtheft.a /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/lib/libtheft.a
install -d /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/include/
install -c inc/theft.h /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/include/
install -c inc/theft_types.h /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/include/
install -d /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/lib/pkgconfig
install -c build/libtheft.pc /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/lib/pkgconfig/
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5
checking for references to /build/ in /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5...
patching script interpreter paths in /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5
stripping (with command strip and flags -S -p) in  /nix/store/49n1y457s8kwndkc142zzdc12f0j8201-theft-0.4.5/lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398944
base-commit: 5377751147d7447d25d8ea74a745e13c1736e07e
