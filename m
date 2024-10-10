From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 23:00:47 +0000
Message-ID: <347805.rc1796196395@nixpkgs.nixlore.dev>
In-Reply-To: <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev> <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#discussion_r1796196395
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -0,0 +1,159 @@
> [...]
> +        assertions = [
> +          {
> +            assertion = cfg.whitelist == null || cfg.blacklist == null;
> +            message = "Can't specify both whitelist and blacklist.";
> +          }
> +        ];
> +
> +        systemd.services.zapret = {

I'm assuming the associated package doesn't build a systemd unit? If `zapret` ships an upstream systemd unit, this could be massively simplified.
