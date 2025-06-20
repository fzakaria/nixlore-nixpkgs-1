From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix postfix group membership
Date: Fri, 20 Jun 2025 23:18:36 +0000
Message-ID: <418568.rc2159754991@nixpkgs.nixlore.dev>
In-Reply-To: <418568.patch.64e7fad03872@nixpkgs.nixlore.dev>
References: <418568@nixpkgs.nixlore.dev> <418568.patch.64e7fad03872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418568#discussion_r2159754991
X-GitHub-Login: SuperSandro2000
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

I cherry-picked this but it doesn't seem to work.

> Jun 21 01:17:32 mail postfix/smtp[2187]: warning: connect to /run/postfix-tlspol/tlspol.sock: Permission denied

Maybe just drop DynamicUser?
