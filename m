From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Fri, 19 Dec 2025 11:15:17 +0000
Message-ID: <387072.c3674667247@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3674667247
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the conversation is drifting off-topic. This issue is **not** about adding git-hooks, it is (essentially) about introducing a policy of documenting things before nitpicking them.
> 
> FYI, there is some related (historic) discussion on git hooks in [NixOS/nixfmt#221](https://github.com/NixOS/nixfmt/issues/221). Maybe we should open a new issue in Nixpkgs to discuss git hooks?
> 
> > [treefmt] was created for Nixfmt only because the formatter itself lost the ability to format multiple files
> 
> Yes, Nixfmt only supports formatting explicitly listed files, and treefmt is smart enough to know which files need formatting (in most cases). But no, that's not the _only_ reason Nixpkgs uses treefmt.
> 
> Nixfmt is one of many formatting and linting tools used when developing Nixpkgs. We use `treefmt` to centralize configuration for each of these tools. If you're curious, you can look through our [treefmt-nix configuration](https://github.com/NixOS/nixpkgs/blob/79bdb25502ad55525b8064ea6782605d309078fe/ci/default.nix#L33-L146).
> 
> You should always be running `treefmt` (e.g., `nix-shell --run treefmt`), **not** `nixfmt`, because other tools may be relevant to the files you've edited. Or we may have specific configuration for the formatters. Or specific pinned versions of the formatter packages.

I feel like this an easy implementation to do I will draft a pr that adds withConfig like treefmt because pre-commit hooks are supposed to be used to run a hook at pre-commit or pre-psuh in this case.
