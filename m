From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Fri, 27 Jun 2025 11:55:33 +0000
Message-ID: <384582.rc2171796591@nixpkgs.nixlore.dev>
In-Reply-To: <384582.rc2169417183@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev> <384582.rc2169417183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#discussion_r2171796591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -884,18 +877,18 @@ in
> [...]
> +        NoNewPrivileges = !useSendmail;
>          # Sandboxing
>          ProtectSystem = "strict";
>          ProtectHome = true;
>          PrivateTmp = true;
> -        PrivateDevices = true;
> -        PrivateUsers = optional (!cfg.mailerUseSendmail) true;
> +        PrivateDevices = !useSendmail;

Let me recheck that and if it fails I'll add a comment with a reason.
