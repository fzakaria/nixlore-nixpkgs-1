From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: updateScript: use upstream declarations and website generation scripts rather than parsing the website
Date: Sun, 22 Dec 2024 13:54:39 +0000
Message-ID: <365900.c2558464655@nixpkgs.nixlore.dev>
In-Reply-To: <365900@nixpkgs.nixlore.dev>
References: <365900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365900#issuecomment-2558464655
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hyrum's Law strikes again...

I mean, the comment says that they know about the issue, so I don't really understand, why we can't have something like `curl kernel.org -L -H 'Accept: application/json'`.

> AFAICT you can just give it a GIT_REPO env var that can just simply be https://git.kernel.org/.

On a first glance it looks like `GitPython` is expecting a local path, but I may be holding it wrong:
```
>>> from git import Repo
>>> Repo("https://github.com/nixos/nixpkgs")
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/gi5ads3qkknzhpvw9x55bpjrzb2jw6lk-python3.12-gitpython-3.1.43/lib/python3.12/site-packages/git/repo/base.py", line 236, in __init__
    raise NoSuchPathError(epath)
git.exc.NoSuchPathError: /home/ma27/https:/github.com/nixos/nixpkgs
```
Even if remote URLs are supported, wouldn't it still mean a _massive_ increase in execution time (as opposed to now) given that a clone (or at least partial clone) is necessary?
