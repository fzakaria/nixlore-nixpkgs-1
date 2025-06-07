From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 07 Jun 2025 10:39:16 +0000
Message-ID: <411958.c2952327245@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-2952327245
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of dealing with removed attributes etc., I think postgresql_18 makes the most sense.

I think the downside of this is that this doesn't really communicate that this attribute is different to the other postgresql versions, i.e. it's not a stable release yet.

The problem with a generic `_beta` attribute is that it's kinda undefined what to do with it in the time between a beta being released and the beta of the next major release.

If we want to provide this on unstable only, we'll need to remove this every time after branch-off which implies even more churn for maintainers.

How do internal schema changes happen in postgresql development anyways? Is this something that can still happen after beta? If so, our module can do even less to protect people from unintended upgrades.

All in all, I wonder if it makes sense to expose the builder function in a slightly better manner to be consumed out-of-tree. Then people can package up whatever they want (assuming the builder doesn't need any larger modifications).
For the organizational reasons outlined above, I'm inclined to give a :-1: now, sorry.
