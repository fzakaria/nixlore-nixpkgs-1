From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 07 Jun 2025 12:20:21 +0000
Message-ID: <411958.c2952424389@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-2952424389
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the downside of this is that this doesn't really communicate that this attribute is different to the other postgresql versions, i.e. it's not a stable release yet.

Well, it does: It has "beta" in the version, thus also in the store path. But see below regarding the NixOS module.

> The problem with a generic `_beta` attribute is that it's kinda undefined what to do with it in the time between a beta being released and the beta of the next major release.

Exactly.

> If we want to provide this on unstable only, we'll need to remove this every time after branch-off which implies even more churn for maintainers.

Yeah, I don't think this is viable.

> If so, our module can do even less to protect people from unintended upgrades.

We could also add this to nixpkgs, but prevent using it in the NixOS module. Would that make a difference for you?

> I wonder if it makes sense to expose the builder function in a slightly better manner to be consumed out-of-tree.

Yes, I think that makes sense in any case.

>assuming the builder doesn't need any larger modifications

And even if we don't package the beta version, we could still add the required conditionals to the builder if that comes up.
