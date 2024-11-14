From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Thu, 14 Nov 2024 15:59:46 +0000
Message-ID: <355716.rc1842477572@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1842477572
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,294 @@
> [...]
> +      group = lib.optionalString (cfg.group == null) "alist";
> +    };
> +    users.groups.alist = lib.optionalAttrs (cfg.group == null) { };
> +
> +    systemd.services.alist = {
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart =

I think a comment would be *very* helpful for anyone who has to make sense of this in the future
