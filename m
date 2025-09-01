From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gaphor
Date: Mon, 01 Sep 2025 20:03:46 +0000
Message-ID: <291281.c3243185274@nixpkgs.nixlore.dev>
In-Reply-To: <291281@nixpkgs.nixlore.dev>
References: <291281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291281#issuecomment-3243185274
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building gaphor-3.1.0 in unstable currently fails with `dulwich<0.23.0,>=0.21.7 not satisfied by version 0.24.1`.

Details
```nix
building the system configuration...
error: builder for '/nix/store/pnms1xwvkfg5hj04fv3086i6b55q5sxq-gaphor-3.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/82m71rxnk5d4zf23154xslysbvxxw2y0-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_unioncache_in_derived_response.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built gaphor-3.1.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/gaphor-3.1.0...OK
       > Repacking wheel as ./gaphor-3.1.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for gaphor-3.1.0-py3-none-any.whl
       >   - dulwich<0.23.0,>=0.21.7 not satisfied by version 0.24.1
       For full logs, run:
         nix log /nix/store/pnms1xwvkfg5hj04fv3086i6b55q5sxq-gaphor-3.1.0.drv
```
Notify @WolfangAukang, @mweinelt
