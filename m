From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix postfix group membership
Date: Wed, 25 Jun 2025 17:39:22 +0000
Message-ID: <418568.rc2167271341@nixpkgs.nixlore.dev>
In-Reply-To: <418568.rc2159754991@nixpkgs.nixlore.dev>
References: <418568@nixpkgs.nixlore.dev> <418568.rc2159754991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418568#discussion_r2167271341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix-tlspol.nix b/nixos/modules/services/mail/postfix-tlspol.nix
> @@ -121,100 +122,111 @@ in
> [...]
> -        SystemCallFilter = [
> -          "@system-service"
> -          "~@privileged @resources"
> +      systemd.services.postfix = {
> +        wants = [ "postfix-tlspol.service" ];
> +        after = [ "postfix-tlspol.service" ];
> +
> +        serviceConfig.SupplementaryGroups = [ "postfix-tlspol" ];

@SuperSandro2000 PTAL
