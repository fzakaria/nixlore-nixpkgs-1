From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 18:51:25 +0000
Message-ID: <361571.rc2121924813@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2120732640@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2120732640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2121924813
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,106 @@
> +{

We have `services.pihole-ftl.openFirewallDHCP` and `services.pihole-ftl.openFirewallWebserver`.

It's a bit messy and fuzzy as to where these belong, because the FTL service is the one that actually hosts the webserver, but this module enables it.

They used to be more independent pieces of software, but have since been more tightly coupled.

We previously considered whether to do away with the `pihole-web` module entirely, but decided it somewhat made sense to keep it.
