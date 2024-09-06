From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: make ueberzug default for image preview
Date: Fri, 06 Sep 2024 04:02:22 +0000
Message-ID: <324319.c2333190649@nixpkgs.nixlore.dev>
In-Reply-To: <324319@nixpkgs.nixlore.dev>
References: <324319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324319#issuecomment-2333190649
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please solve merge conflicts.
> 
> @smancill should be good now

Actually, no, sorry. We never merge `master` back into a feature branch.

But it's easily solved by updating `master`

``` shell
git checkout master
git pull upstream
```

Then rebasing the feature branch in top of `master`:

```
git checkout update_ranger
git rebase master
```

And then force-pushing the branch to update the PR:

```
git push --force origin update_ranger
```

(I am guessing your fork is in `origin`). There should be a single commit in the branch, checked by:

``` shell
git log master..update_ranger
```
