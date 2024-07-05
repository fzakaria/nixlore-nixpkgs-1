From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 12:37:47 +0000
Message-ID: <318599.c2210804452@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2210804452
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm interested in running `cgit` as non-root.

That should have never been a thing. Thanks for cleaning that up.

> - removing options is a lot more than just "fixing permissions"
> - making a service multi-instance is a lot more than just "fixing permissions"

I agree that the scope of this PR goes far beyond removing the obvious footgun and can't be backported in full.

> flagging for backport to 24.05 so we can discuss how we want to handle it.

But that was also an open discussion question.

> keep the old options, and have an instance called default, to which the previous options map

I think doing breaking changes to module interfaces is reasonable on unstable, and ideally we'd have escape hatches for functionality that was covered by removed options.

> think about our users. we have production deployments, depending on this. nobody cares if you think that this is better and we can just update our config. this is not NPM and many of us moved into nixos, exactly to escape the never-ending churn.

No, you don't get to make this "about our users", if your production deployments run on NixOS *Unstable*. You will have to deal with breaking changes that we usually announce in release notes every once in a while. Of course that'll hit you faster on NixOS Unstable.

> How about we introduce the multi-instance options as maybe services.fcgiwraps.<name> and deprecate services.fcgiwrap, forwarding it to services.fcgiwraps.default?

I think that is undesirable.
