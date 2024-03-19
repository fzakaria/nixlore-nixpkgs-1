From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Tue, 19 Mar 2024 16:10:42 +0000
Message-ID: <293838.c2007593125@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2007593125
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Therefore you do not want the source code repository, you want a very specific eyecandy. You are naming it in a misleading way - and arguing for it in a misleading way too.

issue trackers exist outside of the source tree, therefore i don't want the source code repository?
i know that's being overly literal, but i don't know what you're actually trying to say.

the issue tracker being available via the repository webpage is not a an official feature, it is simply a nice situational benefit for users.

> The "issue tracker" of Linux kernel is a freaking mailing list. Indeed many projects still use them - hell, SourceHut was created a decade ago and they use mailing lists!

ok, so the repository page of those projects simply won't link to the issue tracker.  i don't think that's a huge deal.

> Is a mailing list an acceptable value for the meta.eyecandySite you call "repository"? (Don't worry, many of them have HTML-rendered, HTTP-reachable backups...)

no, only an http-browsable source tree is an acceptable value, as the documentation states

> fetchgit does this and no one complained.

1. fetchgit puts its files in a garbage-collected, deduplicated, cached file store.
2. people do complain about nix build speeds being slow.  it's the main downside of nix.

> Also, git allows capturing a single file since at least 1.8.

additional mental load of:
1. remembering/looking up the command to do that
2. reconstructing the git url from the fetcher, or entering a nix repl to evaluate `src.gitRepoUrl`
3. deciding which files to download
4. deciding where to put those files
5. remembering to remove those files when you're done

as opposed to just typing `!nixpkgs PACKAGE_NAME` and clicking a few links.

> Like making all of them using GitHub exclusively?

what?

this proposal works equally well with sites like gitea, gitlab, and SourceHut.  it can even work with custom solutions like `git.kernel.org`.

95% of software projects have some form of http-browsable source tree, and those that don't can simply not set the field and be no worse off than if the field didn't exist.
