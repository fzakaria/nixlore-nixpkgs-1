From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hawkeye: use `finalAttrs` pattern; fix typo
Date: Tue, 15 Apr 2025 14:39:57 +0000
Message-ID: <398841.c2805561014@nixpkgs.nixlore.dev>
In-Reply-To: <398841@nixpkgs.nixlore.dev>
References: <398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398841#issuecomment-2805561014
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `git reset --hard 2a0ba2637bf414a05247530feb9c9b0183f4268d`
will get you back to the current branch. I copied the commit hash from the github UI, you could use `REMOTE/improve-hawkeye` instead where REMOTE is the name of your own fork's remote.

You don't want to use `git reset master` because `master` can be ahead of the current branch.
I would really recommend you consider the rebase workflow instead, as it may be more intuitive.
If you want the correct `reset` command, it should be using one commit before HEAD (`@^` or `HEAD^`).

----

There's actually a section in the git manual for this exact scenario.
So, run `git reset --hard 2a0ba2637bf414a05247530feb9c9b0183f4268d` then look at https://git-scm.com/docs/git-reset#Documentation/git-reset.txt-Splitacommitapartintoasequenceofcommits.
