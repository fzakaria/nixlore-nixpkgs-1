From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sat, 22 Mar 2025 12:03:15 +0000
Message-ID: <392018.rc2008757636@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2008757636
X-GitHub-Login: isabelroses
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

personally this doesn't make sense to me, if you use an enum it makes sense to restrict it, but then also allowing for a str undoes most of the benfits you would have got from the enum. for example `tpc` a typo of `tcp` will no longer be flagged as an error.
