From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 12:04:43 +0000
Message-ID: <417475.c2987847741@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#issuecomment-2987847741
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's better to close and open a new PR with a new branch

Nope, here's all that needs to happen:
- rename the PR title to `awf-extended: init at 3.0.0`
- squash all of the commits into a single commit with the same name
- add yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), call the commit `maintainers: add luigifab` (see [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md))
- set yourself as a maintainer for this package instead of copying the maintainer from `awf`

You should end up with two commits (in that order):
1. `maintainers: add luigifab`
2. `awf-extended: init at 3.0.0`



> One thing is missing: awf-extended can't be installed when awf is installed (files conflicts)
> I'm not sure what to do.

You'd need to rename _everything_ in the upstream project. Most notably the binaries `awf-gtk4` et al, to something like `awf-extended-gtk4`. Then each desktop file needs to be updated with a different filename but also a different `Name=` in the desktop entry. Icons, manpages, locales... But then again one could decide between `nix shell nixpkgs#awf` and `nix shell nixpkgs#awf-extended` and there'd be no conflicts.

But still the question whether or not this is suitable for nixpkgs is still at the table.

I see however that you have made this package into several other repo families, overwriting the old version ([repology](https://repology.org/project/awf-widget-factory/versions)):
- AUR
- Debian
- Fedora
- Mageia
- Slackware

I'll leave it up to a committer to decide what to do with this information...
