From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 16:29:18 +0000
Message-ID: <296718.c2028815027@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#issuecomment-2028815027
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox I have integrated some changes. Most importantly, I added two tests, one for postgres and one for sqlite. I will rewrite one of them to use multiple instances to test it works properly, as you are right I have not tested it with that `concatMapAttrs` function + `mautrix-synapse`. Permissions for synapse are now resolved.

I have made it so that there is one user per instance, but just one `mautrix-meta` group. There is also `mautrix-meta-registration` group, all `mautrix-meta-X` users are in it, and also `matrix-synapse` (if synapse is enabled)

I am thinking if it would make sense to also make integration with postgresql to avoid some manual configuration, like here: https://github.com/NixOS/nixpkgs/pull/296718/files#diff-328b9996eb3362e17270fe65d6ee118c45f1380fcc54ef3c946c8842c5e587e5R20
