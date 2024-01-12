From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:00:41 +0000
Message-ID: <280501.c1889879823@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1889879823
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a treewide change that updates all users of `unstableGitUpdater`:
- Added `hardcodeZeroVersion` or `tagPrefix` as needed, so the script can "find" a tag
- Updated the versions of affected packages to the new schema, so running updaters in bulk (for example `nix-shell maintainers/scripts/update.nix --argstr maintainer OPNA2608` doesn't error out on "the version is different, but the ref / hash is the same" situations

Running `maintainers/scripts/rebuild-amount.sh` says:
```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
    718 x86_64-darwin
   1029 x86_64-linux
```
…which *should* be fine for master, although more than I would've liked :sweat:.

I'll leave notes on individual packages where I think it's worth to point unusual / problematic things out.
