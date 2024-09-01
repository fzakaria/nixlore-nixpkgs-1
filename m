From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: Added the option to load OpenFX plugins
Date: Sun, 01 Sep 2024 17:33:16 +0000
Message-ID: <338464.c2323435508@nixpkgs.nixlore.dev>
In-Reply-To: <338464@nixpkgs.nixlore.dev>
References: <338464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338464#issuecomment-2323435508
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A whole custom module isn’t really needed, and `environment.variables.OFX_SEARCH_PATH = lib.concatStringsSep ":" [ … ];` wouldn’t look much different than a theoretical module.

Did you mean `OFX_PLUGIN_PATH` or is there another variable I am not aware of?

> To be clear: not saying adding it to the wrapper doesn’t make sense or is bad, just enumerating the solution space a bit.

Of course. I just wanted to explain my thought process in detail, no worries.

After thinking about it a little longer, I believe there are three equally valid solutions: 

1. Adding the option to the package. This has decent discoverability and is expressive of what users want to do with the software. The isolation of the plugins to resolve only might be desirable. In this case I believe the wrapper should in fact override the env var, so that only the plugins, which are explicitly installed, are loaded.
2. Creating a module. This is great for discoverability (search.nixos.org), but is, as you stated, kind of superfluous due to its simplicity. It would pave the way for more plugin options in the video space to be added though.
3. Do not add anything to nixpkgs, create a wiki article just like the one I linked above instead. I think this option does not have the best usability, because users first have to find the wiki article which would not be written for resolve directly and then deal with the somewhat confusing fact that adding a package to the list of strings to be concatenated adds it to  the system closure and effectively "installs" it. A module could get around this issue by renaming the option. Then again, overriding an input of the resolve package also is not straightforward.
