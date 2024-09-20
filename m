From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.17.2 -> 4.18.5
Date: Fri, 20 Sep 2024 13:46:17 +0000
Message-ID: <338208.c2363780924@nixpkgs.nixlore.dev>
In-Reply-To: <338208@nixpkgs.nixlore.dev>
References: <338208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338208#issuecomment-2363780924
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out latest master of NixOS/nixpkgs, cherry-picked your commit on top, and tried to build on Linux with
```
$ git cherry-pick 42b98e84927e
$ nix-build -I`pwd` -A mudlet
```
Got a bunch of errors:
```
building '/nix/store/kc0q1p6hqx120dqpli56ng0s8pr4ddp5-mudlet-4.18.5.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/gjfd01l87p1mgj5h29iqj96mdsf1wips-source
source root is source
Running phase: patchPhase
applying patch /nix/store/g369ks4596p0kyn878gp815xqxn34gpv-darwin-AppKit.patch
patching file src/CMakeLists.txt
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/CMakeLists.txt.rej
error: builder for '/nix/store/kc0q1p6hqx120dqpli56ng0s8pr4ddp5-mudlet-4.18.5.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gjfd01l87p1mgj5h29iqj96mdsf1wips-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/g369ks4596p0kyn878gp815xqxn34gpv-darwin-AppKit.patch
       > patching file src/CMakeLists.txt
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/CMakeLists.txt.rej
       For full logs, run 'nix-store -l /nix/store/kc0q1p6hqx120dqpli56ng0s8pr4ddp5-mudlet-4.18.5.drv'.
```
