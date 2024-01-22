From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Mon, 22 Jan 2024 14:01:03 +0000
Message-ID: <264661.c1904065453@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1904065453
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please do not forget to page accordingly package maintainers ... `git blame` is there at least
> 
> I do not think it is reviewers' duty to ping related (module maintainers, previous PR authors and reviewers) people for **every** PR of a NixOS module. If you want that for all PRs, the easiest way I can think of is to teach our CI to do that. If you just want to be notified by PRs you are interested in, you need to find a way to do that on your own. By the way, if people know existing programs for that, please share it.

I strongly disagree with the fact this is not the reviewers' duty to ping related people for every PR regarding a NixOS module, except if such people declined to be pinged. Usually, module authors are package authors and those are kept tightly coupled. I spent a lot of time trying to teach our CI and many other pieces of infrastructure to do a lot of things. Alas, all of that takes time.

Usually, `git blame` / `git log` (on this module, this was quite trivial to obtain from the web UI…) is sufficient IMHO.

> That being said, I will ping people related to the module if the PR is not trivial. If the PR is trivial, I probably will not do so. I think adding a `package` option is trivial, accepted (because there are many similar merged PRs and [this](https://github.com/NixOS/nixpkgs/issues/50476)) and probably does not break users' systems.

I would beg to differ, adding an option like `package` looks trivial, but we had many instances of subtle issues because the way to construct the final `package` requires final tweaks and touchups inside the NixOS module and passing naively a naked package can destroy that final processing phase. I would not expect reviewers who are not expert matter in a package (or the module) to know that aspect of the packaging.

> > the package maintainer field is there
> 
> I do not consider **package** maintainers related because it is possible that a package maintainer does not use NixOS.

You could have verified using `git blame` to conclude that both authors were the same: me.

Either way, I hope I made my point clear, I removed myself from maintenance of Dolibarr because of this answer, I don't share this view of maintenance. I would ask you in the future to please avoid merging PRs on packages/modules I am maintainer of without giving me time to review, a lot of maintainers are like me in that regard, FYI.
