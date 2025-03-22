From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sat, 22 Mar 2025 15:13:29 +0000
Message-ID: <392018.rc2008793872@nixpkgs.nixlore.dev>
In-Reply-To: <392018.rc2008757636@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.rc2008757636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2008793872
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,280 @@
> [...]
> +                  example = "tcp";
> +                  type = types.oneOf [
> +                    (types.enum [
> +                      "tcp"
> +                      "unix"
> +                    ])
> +                    types.str
> +                  ]; # for documentation

i suppose this constitutes some level of abuse of the type system :p 

i'll replace this with just `types.str` and add a comment in the description, since i don't want to impose arbitrary limits on users, unless you have other ideas.
