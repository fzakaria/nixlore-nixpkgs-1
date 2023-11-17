From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compfy: init at 1.7.0; picom-allusive: remove
Date: Fri, 17 Nov 2023 07:03:14 +0000
Message-ID: <268039.c1815840763@nixpkgs.nixlore.dev>
In-Reply-To: <268039@nixpkgs.nixlore.dev>
References: <268039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268039#issuecomment-1815840763
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux 
- [ ] all depending packages build

##### Fixes

Check out the [nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and [those specific to the `pkgs` directory](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). Your commits need to be re-done in some capacity so that logical units of changes are preserved and so that the names are consistent with `nixpkgs` conventions, e.g.

```
compfy: init at 1.7.0
picom-allusive: remove
```

The `compfy: init at 1.7.0` commit needs to include both the derivation and the reference to it in `all-packages.nix` to preserve the adding of that package within a single commit. The `picom-allusive: remove` commit (in addition to a message explaining why on the third line of the commit) needs to include the removal of the derivation, the removal of its reference in `all-packages.nix`, and an alias as described for [removing packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages), e.g.

```nix
picom-allusive = throw "picom-allusive was renamed to compfy in November 2023"; # added 2023-11-17
```

It also didn't build on my system via `nixpkgs-review`, here are the logs:

    last 10 log lines:
    > remote: Counting objects: 100% (108/108), done.
    > remote: Compressing objects: 100% (102/102), done.
    > remote: Total 108 (delta 1), reused 69 (delta 0), pack-reused 0
    > Receiving objects: 100% (108/108), 426.11 KiB | 588.00 KiB/s, done.
    > Resolving deltas: 100% (1/1), done.
    > From https://github.com/allusive-dev/compfy
    >  * branch            HEAD       -> FETCH_HEAD
    > fatal: Not a valid object name
    > Unrecognized git object type:
    > Unable to checkout refs/tags/v1.7.0 from https://github.com/allusive-dev/compfy.git.

##### Possible improvements

Why do you pass a lambda to `mkDerivation`? I find it generally much cleaner to do `mkDerivation rec { ... }`. Is this a holdout from the picom override derivation? And is there a reason you don't still use the picom override pattern like the derivation you show in the [release notes](https://github.com/allusive-dev/compfy/releases/tag/1.7.0)?

Is there a reason that `meta.homepage` points to the picom repo and not to your `compfy` repo?

In `meta.platforms` you specify all, which is not true, picom and its forks should only run on linux.

I don't believe you need to specify `meta.mainProgram` when it's the same as the `pname`.
