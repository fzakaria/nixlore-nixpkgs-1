From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: 0.12.1 -> 0.13.1
Date: Mon, 27 Jan 2025 21:14:59 +0000
Message-ID: <371712.c2616909158@nixpkgs.nixlore.dev>
In-Reply-To: <371712@nixpkgs.nixlore.dev>
References: <371712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371712#issuecomment-2616909158
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make sure I understood it correctly: nixpkgs-review checks which packages are affected by my changes, then takes the current master, applies my changes, and tries to rebuild the packages, right?

I just tried to rebuild `private-gpt` on my local x86_64-linux system.
```bash
error: builder for '/nix/store/43mav7fc2zn81zwl95g1dzrws9kqic35-python3.12-private-gpt-0.6.2.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/59fkdhg9dg3pfim3zqy1r37zjl0wwczr-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/version.txt"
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
       > Successfully built private_gpt-0.6.2-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/private_gpt-0.6.2...OK
       > Repacking wheel as ./private_gpt-0.6.2-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for private_gpt-0.6.2-py3-none-any.whl
       >   - watchdog<5.0.0,>=4.0.1 not satisfied by version 6.0.0
       For full logs, run 'nix log /nix/store/43mav7fc2zn81zwl95g1dzrws9kqic35-python3.12-private-gpt-0.6.2.drv'.
```
To me, this doesn't look like an error caused by a newer version of soundfile. Am I missing something, or is it possible that the packages on the current master also fail to build independently of my changes?
