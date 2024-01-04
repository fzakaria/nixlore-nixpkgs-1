From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create outputsToInstall outputs in main derivation
Date: Thu, 04 Jan 2024 18:44:11 +0000
Message-ID: <270232.c1877588168@nixpkgs.nixlore.dev>
In-Reply-To: <270232@nixpkgs.nixlore.dev>
References: <270232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270232#issuecomment-1877588168
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand these hacks

On one hand, I like to have the man pages split, to avoid bringing doc containers in the closure (to be fair, it might be just some 10-15M extra). To make it work with nix-env and nix-profile-install, we need to override `outputs` of `buildEnv` because `outputsToInstall` is about _genuine_ split outputs. This is reasonable, I think.

> Why do we need to provide outputsToInstall if we then set `outputs = pkgList.outputsToInstall`?

On the other hand, people may pass arbitrary packages to `texlive.withPackages`, which may come with nonstandard `outputsToInstall`'s. To respect that, I merge the `outputsToInstall` values and set the result manually at the end (otherwise `mkDerivation` will make its own choice).

Now this is where I overengineered `texlive.withPackages`. After all, weird `outputsToInstall` values (i.e. not subsets of `[ "out" "man" ]`) must be rare enough, and surely those rare packages will not end up in `texlive.withPackages`.

@veprbl I am happy to simplify the `outputsToInstall` treatment (meaning: just set `outputs` to either `[ "out" ]` or `[ "out" "man" ]` and forget about merging the `outputsToInstall` values).
