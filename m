From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.47.2 -> 2.48.1
Date: Tue, 11 Feb 2025 18:07:37 +0000
Message-ID: <372784.c2651623502@nixpkgs.nixlore.dev>
In-Reply-To: <372784@nixpkgs.nixlore.dev>
References: <372784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372784#issuecomment-2651623502
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting https://nixos.org/manual/nixpkgs/unstable/#fetchgit ([perma link](https://github.com/NixOS/nixpkgs/blob/9dad0f6afba14b7b7ab0185293760339c4f5187e/doc/build-helpers/fetchers.chapter.md#fetchgit-fetchgit)):

> *`leaveDotGit`* (Boolean)
> 
> 	Whether the `.git` directory of the clone should *not* be removed after checkout.
> 	
> 	Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself. Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`. 
> 

IMHO we document very clearly that `leaveDotGit` is not stable.
There are like a hundred uses of `leaveDotGit` in nixpkgs, most of which `rm` the `.git` in `postFetch` as suggested.
Only a handful don't remove `.git`, which has reproducibility issues and should likely be fixed regardless of this PR here.

Given that, I suggest going with option 1.
Meaning, we fix the hashes in `tests.fetchgit`, keep the inherently broken uses of this in nixpkgs as is and also not add a release note.

Opinions?
