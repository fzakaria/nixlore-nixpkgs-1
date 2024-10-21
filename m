From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: fix build
Date: Mon, 21 Oct 2024 12:51:29 +0000
Message-ID: <345252.c2426585061@nixpkgs.nixlore.dev>
In-Reply-To: <345252@nixpkgs.nixlore.dev>
References: <345252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345252#issuecomment-2426585061
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails with:
```
Running phase: checkPhase
--- FAIL: TestScript (0.16s)
    --- FAIL: TestScript/reverse (36.38s)
        testscript.go:558: # Unknown build flags should result in errors. (33.947s)
            # Ensure that the garbled panic output looks correct.
            # This output is not reproducible between 'go test' runs,
            # so we can't use a static golden file. (0.000s)
            # Note that ExportedLibMethod isn't obfuscated.
            # Note that we use long names like "long_lib.go",
            # because an obfuscated filename could realistically end with "lib". (2.426s)
            # Ensure that we cleaned up the temporary files.
            # Note that we rely on the unix-like TMPDIR env var name. (0.000s)
            > [!windows] ! grepfiles ${TMPDIR} 'garble|importcfg|cache\.gob|\.go'
            FAIL: testdata/script/reverse.txtar:24: "$WORK/.tmp" matches "garble|importcfg|cache\\.gob|\\.go"

    --- FAIL: TestScript/goenv (5.94s)
        testscript.go:558: # Ensure that we support temporary directories with spaces and quotes. (0.000s)
            # Unfortunately, due to https://go.dev/issue/22315, cp + exec is racy.
            # Since we run multiple test scripts in parallel as goroutines,
            # if one thread performs a cp while another is forking, the other may keep the
            # file open slightly longer than we think, causing the fork to fail due to the
            # file still being open for writing.
            # Until the root problem is fixed, add a sleep to try to make that narrow window
            # of time less likely to cause problems.
            # TODO(mvdan): remove the sleeps once cp + exec isn't racy anymore. (0.000s)
            # We need to properly quote the path to garble for toolexec.
            # If we don't, characters like spaces or quotes will result in errors.
            # EXEC_PATH is the test binary's os.Executable.
            # Copying it to a path with basename "garble" makes testscript run our main func.
            # Note that double quotes are not allowed in Windows filenames. (5.941s)
            # Ensure that we cleaned up the temporary files. (0.000s)
            > ! grepfiles ${TMPDIR} 'garble|importcfg|cache\.gob|\.go'
            FAIL: testdata/script/goenv.txtar:27: "$WORK/.temp 'quotes' and spaces" matches "garble|importcfg|cache\\.gob|\\.go"

FAIL
FAIL    mvdan.cc/garble 144.124s
FAIL
```

Try adding
```
preBuild = ''
  export TMPDIR=$(mktemp -d)
'';
