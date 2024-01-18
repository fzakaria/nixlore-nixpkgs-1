From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Thu, 18 Jan 2024 12:32:04 +0000
Message-ID: <280539.c1898394370@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1898394370
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On https://github.com/NixOS/nixpkgs/commit/39bd27fd2e71dbcf87efdb675500496fa3cd2633: `a/b` works for me. `j/k` and up/down arrows do not work.

I notice that the version of `pythonPackages.notebook` at the problematic commit is `7.0.3`. The release notes for `7.0.3` indicate that they bumped its `jupyterlab` dependencies to `~4.0.5`, as you can see e.g. here:

https://github.com/jupyter/notebook/blob/v7.0.3/app/package.json#L27-L99

So, I'd surmise the following:

* Jupyter Notebook wasn't expecting to be run with `jupyterlab` version `4.0.9`, which is the version the problematic commit bumps it to.
* This is a semver mistake on the Jupyter team's part, as 4.0.9 should be compatible but causes a regression here. (As a reminder partially to myself, `~4.0.5` means "any version like `4.0.x`," i.e. patch bumps only.)
* This is not a Nix packaging issue, as we followed semver. Although perhaps we could avoid such issues in the future if we didn't bump dependencies like `jupyterlab` too far ahead like this.
