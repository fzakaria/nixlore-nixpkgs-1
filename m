From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 09:50:33 +0000
Message-ID: <278750.r1822932753@nixpkgs.nixlore.dev>
In-Reply-To: <278750@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#pullrequestreview-1822932753
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

missed that the darwin build is failing. need to add `CXXFLAGS=-std=c++14 -Wno-error=reserved-user-defined-literal` but the `configureFlags` doesn't allow spaces, but the env var does so i guess back to

`env.CXXFLAGS = "-std=c++14 -Wno-error=reserved-user-defined-literal";`

which will build on x64 darwin. sorry about that.

x64 darwin build is failing
<pre>
dig.cpp:381:58: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
        fprintf(state->auditFile, "\nSkipped the first %"PRIu64 "bytes of %s...\n",
                                                         ^

dig.cpp:384:52: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
            fprintf(stdout, "\nSkipped the first %"PRIu64 "bytes of %s...\n",
                                                   ^

dig.cpp:621:63: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                fprintf(stdout, "A %s header was found at : %"PRIu64 "\n",
                                                              ^

dig.cpp:650:86: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                            "Memory reallocation performed, total header storage = %"PRIu64 "\n",
                                                                                     ^

dig.cpp:759:63: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                fprintf(stdout, "A %s footer was found at : %"PRIu64 "\n",
                                                              ^

dig.cpp:787:86: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                            "Memory reallocation performed, total footer storage = %"PRIu64 "\n",
                                                                                     ^

dig.cpp:994:41: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                fprintf(stdout, "Read %"PRIu64 " bytes from image file.\n", bytesread);
                                        ^

dig.cpp:1109:47: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
        fprintf(stdout, "Total file size is %"PRIu64 " bytes\n", filesize);
                                              ^

dig.cpp:1540:35: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
        fprintf(stdout, "\" --> %"PRIu64 " files\n", currentneedle->numfilestocarve);
                                  ^

dig.cpp:1918:64: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
        fprintf(stdout, "# of blocks in coverage blockmap is %"PRIu64 ".\n",
                                                               ^

dig.cpp:1973:64: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
        fprintf(stdout, "# of blocks in coverage blockmap is %"PRIu64 ".\n",
                                                               ^

dig.cpp:2287:80: warning: unused parameter 'inReader' [-Wunused-parameter]
fseeko_use_coverage_map(struct scalpelState *state, ScalpelInputReader * const inReader, off64_t offset) {
                                                                               ^
dig.cpp:2305:27: warning: comparison of integers of different signs: 'unsigned long long' and 'off_t' (aka 'long long') [-Wsign-compare]
        while (totalbytes < (offset > 0 ? offset : offset * -1) &&
               ~~~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dig.cpp:2327:35: warning: comparison of integers of different signs: 'unsigned long long' and 'off_t' (aka 'long long') [-Wsign-compare]
                    && totalbytes < (offset > 0 ? offset : offset * -1)) {
                       ~~~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
dig.cpp:2377:68: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                "Coverage map decreased current file position by %"PRIu64 " bytes.\n",
                                                                   ^

dig.cpp:2353:95: warning: unused parameter 'inReader' [-Wunused-parameter]
static off64_t ftello_use_coverage_map(struct scalpelState *state, ScalpelInputReader * const inReader) {
                                                                                              ^
dig.cpp:2402:59: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                "Issuing coverage map-based READ, wants %"PRIu64 " bytes.\n",
                                                          ^

dig.cpp:2428:61: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                        "fread using coverage map to skip %"PRIu64 " bytes.\n", bytestoskip);
                                                            ^

dig.cpp:2453:59: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                        "fread using coverage map found %"PRIu64 " consecutive bytes.\n",
                                                          ^

dig.cpp:2468:70: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                    fprintf(stdout, "fread using coverage map read %"PRIu64 " bytes.\n",
                                                                     ^

dig.cpp:2882:35: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
            if(fprintf(dbfile, "%"PRIu64 "\n", currentneedle->offsets.numheaders)
                                  ^

dig.cpp:2916:35: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
            if(fprintf(dbfile, "%"PRIu64 "\n", currentneedle->offsets.numfooters)
                                  ^

dig.cpp:2928:33: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
                    (dbfile, "%"PRIu64 "\n",
                                ^

5 warnings and 19 errors generated.
make[1]: *** [Makefile:536: dig.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-scalpel-2.1.drv-0/source/src'
make: *** [Makefile:534: all-recursive] Error 1
</pre>
