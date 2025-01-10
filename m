From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Fri, 10 Jan 2025 22:53:57 +0000
Message-ID: <372597.c2584660657@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-2584660657
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have code to do *essentially* this. It’s not yet public but I will work on that. I say *essentially* as it is more aimed at using in devshells.

It may be some time before projects adapt the checksums (as it is still opt-in afaik), so `gemset.nix` will likely still be necessary for some time. While the code I have does not use IFD, for usage in nixpkgs the `Gemfile.lock` will still have to manually vendored to avoid IFD. As a result I don’t see it as a *huge* improvement for nixpkgs usage, but it is pretty great for devshells where the `Gemfile.lock` is in the local filesystem. As such, I’ll probably initially open-source it as an out-of-tree project and later upstream into nixpkgs.
