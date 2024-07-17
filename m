From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage Cannot Append to Environment Variables
Date: Wed, 17 Jul 2024 18:56:53 +0000
Message-ID: <277750.c2234030085@nixpkgs.nixlore.dev>
In-Reply-To: <277750@nixpkgs.nixlore.dev>
References: <277750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277750#issuecomment-2234030085
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So much so that when we ran into this issue, we abandoned our effort to move our Containerfiles to nix.

Personally, when building containers with Nix, I haven't really found a use for base images. I figured that usually one would package the application into Nix, so that it's usable with or without containers, and then wrap it in a container for deployment; it would then pull with it its Nix-packaged dependencies in both cases. Anyway, that's not important.

> As a user, I'd prefer an escaping syntax, but if not, at least having something equivalent built in would be very helpful.

I don't think we should support `$VAR` syntax in `config.Env`, as that would be diverging from one standard to cherry-pick from another. It's also a little superfluous to support a variable referencing syntax when Nix already has native string interpolation. It would also be a breaking change, considering that there are sometimes good reasons to use the `$` character in environment variable values.

Would you like to submit a pull request to add the above helper to `dockerTools`? Or maybe split it into something that extracts just the image config, and then a desired variable from it. I won't be able to formally approve or merge it, and I can't promise that it will be accepted, but I can help where I can otherwise.
