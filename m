From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Sat, 02 Aug 2025 19:43:05 +0000
Message-ID: <423262.c3146690497@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3146690497
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git clone --filter=blob:none ...`
> \- @ eclairevoyant _at https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3047206216_
```shell
git clone --verbose --branch main --filter=blob:none ...
```
i just did ran above mentioned command today, and wow, it seems that:
* it's _just like_ `git clone --depth 1` in the sense that:
  * it doesn't downloads the patch / diff of the commits, only their metadata.
  * all the files at head are downloaded (not confirmed):
    _i thought that the "blob" thing is referring to blob files_
* it's _much better_ than shallow as it can fetch those diffs when needed.  and quoting others, it avoids its pitfalls.
* the "fetch diffs" happens automatically when scrolling through the commits panel in lazygit, i didn't figure out how to do it via which command in vanilla CLI git.

[single-branch]: https://git-scm.com/docs/git-clone#Documentation/git-clone.txt---no-single-branch "Git - git-clone Documentation"
[git-clone]: https://git-scm.com/docs/git-clone#Documentation/git-clone.txt---filterfilter-spec "Git - git-clone Documentation"
[git-rev-list]: https://git-scm.com/docs/git-rev-list#Documentation/git-rev-list.txt---filterfilter-spec "Git - git-rev-list Documentation"
[remote add]: https://git-scm.com/docs/git-remote#Documentation/git-remote.txt-add "Git - git-remote Documentation"
[remote set-branches]: https://git-scm.com/docs/git-remote#Documentation/git-remote.txt-set-branches "Git - git-remote Documentation"

git official documentation is _VERY DENSE_ in its terminologies sometimes.  _"filter blob"_[git-clone] and [git-rev-list] lol, never specifies what kind of blobs it's talking about.  maybe it was unique back in the day, but nowadays, a git repo contains _all sorts of_ blobs even in its sources.

the entry in `.git/config` corresponding to the remote added with above command looks like follows:

* note the `promisor` and `partialclonefilter` keys.
* ```properties
  [remote "origin"]
  	url = https://github.com/***.git
  	fetch = +refs/heads/***:refs/remotes/origin/***
  	promisor = true
  	partialclonefilter = blob:none
  
  ```
----
p.s.:

* it _seems_ that the functionality of  `--track` flag (i.e. setting the `fetch`es correctly) from `git [remote add]` in `git clone` is partially accomplished by `--[single-branch]` flag
