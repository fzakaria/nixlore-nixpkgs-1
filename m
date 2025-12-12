From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Fri, 12 Dec 2025 23:03:21 +0000
Message-ID: <387072.c3648445764@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3648445764
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Using lint-staged fixes this.
> 
> How? Is this something we could implement in treefmt itself?

`treefmt` (without arguments) runs the configured formatters on the entire tree, unless it's cached. The way that I have it set up, `lint-staged` ends up running a command like `treefmt -- pkgs/by-name/fo/foo/package.nix nixos/modules/programs/foo.nix`, i.e., it only runs the formatters on the changed files.

That is where the speed-up comes from: only running treefmt on the changed files. For first-time contributors, there's nothing that can be done on on treefmt's side to improve this: there is no way to cache if it hasn't been run.

For worktrees, perhaps something could be done? I think making the cache global and solely content-addressed (i.e. make the path of the file being checked irrelevant) would do it. But I'm sure there'd be a performance tradeoff there.
