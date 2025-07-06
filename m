From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc: mention adding maintainers must be done in a separate commit
Date: Sun, 06 Jul 2025 21:16:31 +0000
Message-ID: <410292.c3042626169@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292#issuecomment-3042626169
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why does the .git folder take up 5 gigs even though i cloned with --depth=1 ?
>
> \- _@gwennlbh at https://github.com/NixOS/nixpkgs/pull/410292#issuecomment-2909601931_

hi!

* the reason is that git `fetch`es _ALL_ the branches of the remote repos.  this becomes some 200 branches for a single upstream remote.
* the solution is to tell git to `track` only the branches you need, so, the particular branch on your `origin` remote, and `master` branch on `upstream` remote.
* then specify the `--depth=1` as usual while `git fetch`ing.

the benefits are huge, as i shared in my following quoted comment.

_update: i just `fetch`ed master at `--depth=1 --verbose`, and while it showed `receiving objects: ... 16.29 MiB` but the  `.git/` went from 62 MiB to 106 MiB.  so, a single branch at 1 depth is ~50 MiB in stoarge._

> `.git/` got HUGE (~4.7 GiBs, ~6.8M objects), probably as the clone tracked all ~200 upstream branches.   & `lazygit` couldn't function properly.  now that i had already pushed the `theia-ide` branch to `origin`, i could freely create a new fresh clone tracking only single branches of both `upstream` and `origin`.  its `.git/` is just 61.4MiB with just ~82K objects.
>
> \- _https://github.com/NixOS/nixpkgs/pull/421273#issuecomment-3019586611_

though this is not possible in lazygit (v0.52.0) as far as i know.  but using plain git-cli, this can be done in various ways equivalent to follows (in decreasing order of recomendation):

1. by specifying `-t <branch>` while adding remote:

    ```shell
    git remote add upstream -t master [-t <other-branches...>] https://github.com/NixOS/nixpkgs.git
    ```
2. by using `set-brances` git subcommand.  this will replace the currently tracked branches, so you will have to list all the branches you want to fetch here.

    ```
    git remote set-branches upstream master <other-branches...>
    ```
3. manually tweak the `.git/config` file, and remove the entries under `[remote ...].fetch` containing the asterisk `*`  in them with explicitly specified branches; one tab indented `fetch` line for every branch you want. so to get resultant something like follows.  But do this ONLY if you understand the implications.

    ```ini
    [remote "upstream"]
    	url = https://github.com/NixOS/nixpkgs.git
    	fetch = +refs/heads/master:refs/remotes/upstream/master
    ```
