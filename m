From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 16 Apr 2025 14:26:52 +0000
Message-ID: <398667.rc2047061841@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047048065@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047048065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2047061841
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "headscale.service" ];
> +      requires = [ "headscale.service" ];
> +
> +      serviceConfig = {
> +        User = config.services.headscale.user;
> +        Group = config.services.headscale.group;

No, this service depends on `headscale`'s settings which is a different package: `headscale` vs. `headplane`.
