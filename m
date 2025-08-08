From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 15.3.1
Date: Fri, 08 Aug 2025 11:47:12 +0000
Message-ID: <424476.c3167598152@nixpkgs.nixlore.dev>
In-Reply-To: <424476@nixpkgs.nixlore.dev>
References: <424476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424476#issuecomment-3167598152
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion this package needs to be rewritten.
> 
> It is a javascript application, so should follow the standards in https://nixos.org/manual/nixpkgs/unstable/#language-javascript
> 
> Which means using `buildNpmPackage`
> 
> Not to mention that the current source does not build:
> 
> `error: builder for '/nix/store/s3nv61c7a8jc33xlxdgy2j2v4x198hd2-ccusage-15.3.1.drv' failed with exit code 1;`

@Ramblurr But the upstream package uses `bun`, not `npm`. What is the suggested approach here? Here's what the linked guidelines say about this:

> Try to respect the package manager originally used by upstream (and use the upstream lock file) 
> A lock file (package-lock.json, yarn.lock…) is supposed to make reproducible installations of node_modules for each tool.
> 
> Guidelines of package managers, recommend to commit those lock files to the repos. If a particular lock file is present, it is a strong indication of which package manager is used upstream.
> 
> It’s better to try to use a Nix tool that understand the lock file. Using a different tool might give you hard to understand error because different packages have been installed.
> 
> Using a different tool forces to commit a lock file to the repository. Those files are fairly large, so when packaging for nixpkgs, this approach does not scale well.
> 
> Exceptions to this rule are:
> 
> When you encounter one of the bugs from a Nix tool. In each of the tool specific instructions, known problems will be detailed. If you have a problem with a particular tool, then it’s best to try another tool, even if this means you will have to recreate a lock file and commit it to nixpkgs. In general yarn2nix has less known problems and so a simple search in nixpkgs will reveal many yarn.lock files committed.
> 
> Some lock files contain particular version of a package that has been pulled off npm for some reason. In that case, you can recreate upstream lock (by removing the original and npm install, yarn, …) and commit this to nixpkgs.
> 
> The only tool that supports workspaces (a feature of npm that helps manage sub-directories with different package.json from a single top level package.json) is yarn2nix. If upstream has workspaces you should try yarn2nix.

"upstreaming using a package manager not natively supported by nix tools" isn't one of the exceptions listed above - but maybe it should be?
