From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 11:36:19 +0000
Message-ID: <318599.c2210718570@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2210718570
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handling of this PR leaves a lot to be desired:

- removing options is a lot more than just "fixing permissions"
- making a service multi-instance is a lot more than just "fixing permissions"
- if existing rename/deprecation helpers cannot be used, please add custom warnings
- if a change to an important service like this cannot be made backward compatible, it's better to roll a new service name, instead of breaking the existing one

> Not quite sure how to handle it on stable :/

@LeSuisse easy: we don't. It's bad enough to break options between releases. Breaking options on a stable release is absolutely unacceptable. I'd usually not blame the author in this, but since @pacien is also a Member, you should also be held to a higher standard.

I'd also implore everybody involved in this mess to rethink a few options to move forward from this:

- keep the old options, and have an instance called `default`, to which the previous options map
- handle different features / refactors in different PRs
- think about our users. we have production deployments, depending on this. nobody cares if you think that this is better and we can just update our config. this is not NPM and many of us moved into nixos, exactly to escape the never-ending churn.

Please be more considerate when changing stuff!
