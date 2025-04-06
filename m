From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: make executable runnable
Date: Sun, 06 Apr 2025 19:50:14 +0000
Message-ID: <388010.c2781611029@nixpkgs.nixlore.dev>
In-Reply-To: <388010@nixpkgs.nixlore.dev>
References: <388010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388010#issuecomment-2781611029
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect thinks this change causes issues with all packages using the `wafHook`.
```
1da8df70f6058e34e92129e5b9fbc430d2ef29c0 is the first bad commit
commit 1da8df70f6058e34e92129e5b9fbc430d2ef29c0 (HEAD)
Author: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
Date:   Thu Mar 27 12:42:10 2025 -0400

    waf: make executable runnable (#388010)

 doc/hooks/waf.section.md          |  2 +-
 pkgs/by-name/wa/waf/package.nix   | 12 ++++++++++--
 pkgs/by-name/wa/waf/setup-hook.sh |  3 +--
 3 files changed, 12 insertions(+), 5 deletions(-)
```
When building for example `pflask` we can see the following error:
```
        > Running phase: configurePhase
        > waf configure flags: --prefix=/nix/store/z7s711j7fvgz7wnsrb2sr2596szai1zd-pflask-unstable-2018-01-23 configure
        >   File "/nix/store/gx4wnpg1aqs6d1pbdn65bynz22n7ambl-waf-2.0.27/bin/waf", line 2
        >     export PYTHONPATH='/nix/store/gx4wnpg1aqs6d1pbdn65bynz22n7ambl-waf-2.0.27/lib/python3.12/site-packages'
        >            ^^^^^^^^^^
        > SyntaxError: invalid syntax
```
This is because for some reason the wrapped excutable (a shell script) is being called through the python interpreter.
