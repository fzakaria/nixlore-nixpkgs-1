From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Tue, 15 Jul 2025 18:23:38 +0000
Message-ID: <417836.c3074901952@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-3074901952
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wanted to add some extra info:
> there are quite a few packages that do not use `cd` or `pushd` to go into the `$out` directory. Instead they delete/move the conflicting package from the cwd.

This inspires me to automatically add "source modules" right under CWD matching the installed modules to `disabledTestPaths`. This prevents the import-mismatched error and is cleaner than removing the source modules.

> > This change causes `python3Packages.purl` to fail during `pytestCheckPhase`.
> 
> I'm afraid that this is the kind of breakages I was afraid of.

`python3Packages.purl` now builds with the automatic path exclusion by default.
