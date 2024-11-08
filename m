From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: start after `network-online.target`
Date: Fri, 08 Nov 2024 01:25:11 +0000
Message-ID: <353542.rc1833575537@nixpkgs.nixlore.dev>
In-Reply-To: <353542.rc1832222426@nixpkgs.nixlore.dev>
References: <353542@nixpkgs.nixlore.dev> <353542.rc1832222426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353542#discussion_r1833575537
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -308,7 +308,7 @@ in
>          {
>            description = "Authelia authentication and authorization server";
>            wantedBy = [ "multi-user.target" ];
> -          after = [ "network.target" ];
> +          after = [ "network-online.target" ]; # Checks SMTP notifier creds during startup

Manually applied, thanks!
