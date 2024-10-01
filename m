From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/redlib: format, add maintainer, add cfg.settings, use upstream systemd unit
Date: Tue, 01 Oct 2024 14:57:21 +0000
Message-ID: <345715.rc1783020513@nixpkgs.nixlore.dev>
In-Reply-To: <345715.patch.4a0893c1866a@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev> <345715.patch.4a0893c1866a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715#discussion_r1783020513
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
> @@ -41,50 +67,51 @@ in
> [...]
> -          RestrictSUIDSGID = true;
> -          SystemCallArchitectures = "native";
> -          SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> -          UMask = "0077";
> -        };
> +      wantedBy = [ "default.target" ];
> +      environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
> +      serviceConfig = {

I'm confused by the systemd unit change. That doesn't seem like a thing we want to do. Was it broken? Otherwise I would hardly vote for keeping the hardening.
