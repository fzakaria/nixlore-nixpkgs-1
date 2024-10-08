From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: fetching the same repo from different places causes a different FOD, incompatible with other fetchers
Date: Tue, 08 Oct 2024 02:19:53 +0000
Message-ID: <347212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347212
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A few days ago I when attempting to review an ffmpeg bump, the ffmpeg git host was down. That's what we have mirrors for though, so I went ahead and simply `nix-prefetch-github`'d the GH mirror. But building ffmpeg would still try to fetch from the ffmpeg git host.

The reason is that fetchgit uses this function on the given `url` and `rev` parameters to determine the `name` of the FOD:

https://github.com/NixOS/nixpkgs/blob/3d73f313273750fb9044fcd8facafefa50cf311a/pkgs/build-support/fetchgit/default.nix#L2-L11

In the case of the ffmpeg git host this results in `name = "ffmpeg"`.

All other relevant fetchers for directory structures (`fetchFrom(*GitHost)`, `fetchzip`) use `source` as the name however and a FOD with the same hash but different names is a different derivation in Nix.

The other fetchers choose `name = "source"` to facilitate replacing the FOD with any other that shares the same contents, no matter where you get them from. You could fetchzip a tarball and it'd be the same FOD as fetching some rev from GitHub as long as the contents are the same.

## Proposal

`fetchgit` should also use `name = "source"` by default instead of the git repo name.

This actually also confused me when I was watching the nom output as Nix was getting stuck on building the "ffmpeg" derivation... 

## Difficulties

Changing the default `name` would change all FODs that do not override `name`. A hydra eval would then have to re-fetch every fetchgit in Nixpkgs again which could be a significant load we'd put on the git hosts services.

OTOH, according to my grep, there only appear to be ~400 files that mention fetchgit in Nixpkgs which isn't *that* many if we assume each file to contain one fetchgit FOD. This does not in any way account for automated use of `fetchgit`; i.e. applying to an entire package set.

## Alternative

We could instead introduce `fetchgit2` which uses `name = "source"` by default and let its use be introduced organically rather than all at once.

While we're at it, we could also use that opportunity to deprecate/change `leaveDotGit` as it's fundamentally broken right now: https://github.com/NixOS/nixpkgs/issues/8567

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347212
