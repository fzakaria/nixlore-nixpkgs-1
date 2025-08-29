From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 29 Aug 2025 18:33:48 +0000
Message-ID: <419487.rc2310835017@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163255020@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163255020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2310835017
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.timekpr;
> +  targetBaseDir = "/var/lib/timekpr";
> +  timekprUser = "root";
> +  timekprGroup = "root";

> Implementing the systemd unit in a NixOS module would not only give us full control, it'd also allow end-users to tweak/change/extend things via the module system.



> The unit file itself looks quite simple, so reproducing it in Nix should work well.


I won't block on this, but it'd be great to see follow-up work that re-implements the unit as a NixOS module.

---

> I can double check systemd permissions, but I'm skeptical that running a service that manages user processes as anything other than root will be effective.

I think this discussion has been open long enough with no one able to provide a clear answer on whether we can use a dedicated system/service user for the unit, rather than root.

If anyone stumbles on this post-merge and knows a better approach, they can submit issues or PRs.
