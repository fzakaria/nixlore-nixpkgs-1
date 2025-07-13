From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Sun, 13 Jul 2025 16:51:22 +0000
Message-ID: <423898.c3067163560@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3067163560
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @1randomguy :wave: Yes, I often merge ddclient stuff -- I'm even listed as a maintainer.

About the PR, I prefer secrets to only contain secrets, but the secretsFile option requires knowing about which keys to use / the ddclient config format. The two keys you mention here, apikey and secretapikey, only one of them is a secret (according to https://ddclient.net/protocols.html#porkbun). An alternative to "secretsFile" would be a more specific "secretApiKeyFile". My ddclient usage is simple, so I'm not familiar with all the various protocols and configs that users might want to write, and whether my proposal makes sense. What do you think of specific "secret" options? (We could also have both, and only use secretsFile as an escape hatch?)
