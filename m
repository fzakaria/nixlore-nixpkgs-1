From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.31.0 -> 1.32.2
Date: Wed, 29 May 2024 09:37:51 +0000
Message-ID: <313092.c2136980135@nixpkgs.nixlore.dev>
In-Reply-To: <313092@nixpkgs.nixlore.dev>
References: <313092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313092#issuecomment-2136980135
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this just deletes the .git directory and the test is failing again:
```
buf> --- FAIL: TestWorkspaceGit (0.02s)
<some lines are omitted>
buf>            Messages:       expected exit code 1 to be one of [0]
buf>                            :args: 'build' '../../../../.git#ref=HEAD,subdir=private/buf/cmd/buf/testdata/workspace/success/dir/proto'
buf>                            stdout: 
buf>                            stderr: Failure: could not clone file:///build/source/.git: exit status 128
buf>                            fatal: '/build/source/.git' does not appear to be a git repository
buf>                            fatal: Could not read from remote repository.
buf>                        
buf>                            Please make sure you have the correct access rights
buf>                            and the repository exists.
```
~~Maybe we will have better luck with this:~~ Never mind, this deletes the .git directory as well.

https://github.com/NixOS/nixpkgs/blob/f478e1cb40ff17ef02ab22f45e0512868b0c86c6/pkgs/applications/misc/process-compose/default.nix#L21-L27

Many other packages just skip the tests that require git, because of reproducibility issues, we should do the same @aaronjheng.

Just out of curiosity, I cloned buf to 2 times to the same path, and they differ a lot, definitely not worth patching this for a test. Still weird that I got the same hash with nix on my machine and a vm with `leaveDotGit = true` and without overriding `postFetch`.

diff buf.1 buf.2
```
Binary files buf.1/.git/index and buf.2/.git/index differ
diff -r buf.1/.git/logs/HEAD buf.2/.git/logs/HEAD
1c1
< 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976547 +0200	clone: from https://github.com/bufbuild/buf.git
---
> 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976566 +0200	clone: from https://github.com/bufbuild/buf.git
diff -r buf.1/.git/logs/refs/heads/main buf.2/.git/logs/refs/heads/main
1c1
< 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976547 +0200	clone: from https://github.com/bufbuild/buf.git
---
> 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976566 +0200	clone: from https://github.com/bufbuild/buf.git
diff -r buf.1/.git/logs/refs/remotes/origin/HEAD buf.2/.git/logs/refs/remotes/origin/HEAD
1c1
< 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976547 +0200	clone: from https://github.com/bufbuild/buf.git
---
> 0000000000000000000000000000000000000000 8c703f449fc7235698d801e048318bfb2cb8adc0 Gutyina Gergő <gutyina.gergo.2@gmail.com> 1716976566 +0200	clone: from https://github.com/bufbuild/buf.git
Only in buf.1/.git/objects/pack: pack-205398b78bd190433bc712e23a9e4db7b6dac2c2.idx
Only in buf.1/.git/objects/pack: pack-205398b78bd190433bc712e23a9e4db7b6dac2c2.pack
Only in buf.1/.git/objects/pack: pack-205398b78bd190433bc712e23a9e4db7b6dac2c2.rev
Only in buf.2/.git/objects/pack: pack-88242ddc726b1fe5698e5eace21da910bffa3070.idx
Only in buf.2/.git/objects/pack: pack-88242ddc726b1fe5698e5eace21da910bffa3070.pack
Only in buf.2/.git/objects/pack: pack-88242ddc726b1fe5698e5eace21da910bffa3070.rev
```
