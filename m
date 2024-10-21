From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: fix build
Date: Mon, 21 Oct 2024 11:24:23 +0000
Message-ID: <345252.c2426399038@nixpkgs.nixlore.dev>
In-Reply-To: <345252@nixpkgs.nixlore.dev>
References: <345252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345252#issuecomment-2426399038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `linux`:
```
Building subPackage ./scripts
package mvdan.cc/garble/scripts: build constraints exclude all Go files in /build/source/scripts
Running phase: checkPhase
--- FAIL: TestScript (0.04s)
    --- FAIL: TestScript/gogarble (53.94s)
        testscript.go:558: # Ensure that "does not match any packages" works. (0.192s)
            # A build where just some packages are obfuscated. (13.973s)
            # Obfuscated packages which import non-obfuscated std packages.
            # Some of the imported std packages use "import maps" due to vendoring,
            # and a past bug made this case fail for "garble build". (14.863s)
            # Go back to the default of obfuscating all packages. (0.000s)
            # Try garbling all of std, given some std packages.
            # No need for a main package here; building the std packages directly works the
            # same, and is faster as we don't need to link a binary.
            # This used to cause multiple errors, mainly since std vendors some external
            # packages so we must properly support ImportMap.
            # Plus, some packages like net make heavy use of complex features like Cgo.
            # Note that we won't obfuscate a few std packages just yet, mainly those around runtime. (7.383s)
            # Link a binary importing net/http, which will catch whether or not we
            # support ImportMap when linking.
            # Also ensure we are obfuscating low-level std packages. (0.892s)
            # The same low-level std packages appear in plain sight in regular builds. (0.411s)
            # Also check that a full rebuild is reproducible, via a new GOCACHE.
            # This is slow, but necessary to uncover bugs hidden by the build cache.
            # We also forcibly rebuild runtime on its own, given it used to be non-reproducible
            # due to its use of linknames pointing at std packages it doesn't depend upon. (16.092s)
            > [darwin] skip 'see https://github.com/burrowers/garble/issues/609'
            > env GOCACHE=${WORK}/gocache-empty
            > exec garble build -a runtime
            > exec garble build -o=out_rebuild ./stdimporter
            > bincmp out_rebuild out
            diffoscope not found; skipping
            wrote files to bincmp_output/file1-3828505660 and bincmp_output/file2-1548964675
            FAIL: testdata/script/gogarble.txtar:53: out_rebuild and out differ; diffoscope above, size diff: -4096

FAIL
FAIL    mvdan.cc/garble 53.995s
FAIL
```
