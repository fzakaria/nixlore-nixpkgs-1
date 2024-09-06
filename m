From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Fri, 06 Sep 2024 12:30:31 +0000
Message-ID: <340073.rc1747045680@nixpkgs.nixlore.dev>
In-Reply-To: <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1747045680
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -225,6 +253,29 @@ in {
> [...]
> +            group = cfg.group;
> +            argument = "/run/wrappers/bin/ndsudo";
> +          };
> +        };
> +
> +        "/run/netdata/ndsudo/runtime-dependencies" = {
> +          "L+" = {
> +            mode = "0755";

Should this be maybe something like `0550` (`r-xr-x---`)?
