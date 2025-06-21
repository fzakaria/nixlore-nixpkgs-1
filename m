From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix postfix group membership
Date: Sat, 21 Jun 2025 03:30:09 +0000
Message-ID: <418568.rc2159848470@nixpkgs.nixlore.dev>
In-Reply-To: <418568.rc2159754991@nixpkgs.nixlore.dev>
References: <418568@nixpkgs.nixlore.dev> <418568.rc2159754991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418568#discussion_r2159848470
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

That is likely because the systemd unit runs the master process, but the processes it creates don't inherit that group membership. These processes run as the postfix user, so I added the group membership there instead.

Pushed an update and would appreciate you trying once more.
