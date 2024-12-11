From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Wed, 11 Dec 2024 00:06:31 +0000
Message-ID: <346776.c2533268364@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#issuecomment-2533268364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you also test the combination with recommendedUwsgiSettings?

I think I forgot that. 🙈 When enabling it for searxng, I get a very similar error.

> So apparently nginx somewhere sets those defaults and our declaration discards these settings?

Yeah, we include ``include ${cfg.package}/conf/uwsgi_params;`` at a higher level and the uwsgi_param directives at the lower level completely overwrite that.
