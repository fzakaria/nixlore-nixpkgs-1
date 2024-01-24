From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:17:56 +0000
Message-ID: <283447.c1908015093@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908015093
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, yeah!  Those are  good examples. Compare [`oci-containers`](https://search.nixos.org/options?channel=unstable&show=virtualisation.oci-containers.containers.%3Cname%3E.environmentFiles&from=0&size=50&sort=relevance&type=packages&query=virtualisation.oci-containers.containers.%3Cname%3E.env) with [`vaultwarden`](https://search.nixos.org/options?channel=unstable&show=services.vaultwarden.environmentFile&from=0&size=50&sort=relevance&type=packages&query=services.vaultwarden.environmen).

The former looks pretty bad: you've got two very similar sounding options and, if you're a user, it's not at all clear what you should configure where.  The latter documents what the point of `environmentFile` is.  I'd be fine with expanding the options documentation like this.  We actually have a comment to this extent in the manual, but there's no link from the options to the manual.

So, if we don't want to get rid of `environment`, I'd say we should at least copy some of the manual text into one of the two options, and also clarify in the warning in the manual that the two options have different security implications.
