From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: do not eat Let's Encrypt's request limits if misconfigured on first try
Date: Tue, 14 Nov 2023 19:29:11 +0000
Message-ID: <266155.rc1393161061@nixpkgs.nixlore.dev>
In-Reply-To: <266155.rc1389333728@nixpkgs.nixlore.dev>
References: <266155@nixpkgs.nixlore.dev> <266155.rc1389333728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266155#discussion_r1393161061
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -345,6 +345,9 @@ let
>        serviceConfig = commonServiceConfig // {
>          Group = data.group;
>  
> +        # Let's Encrypt allows 5 retries per hour, this avoids eating them all up if something is misconfigured upon the first try
> +        RestartSec = 15 * 60;

Great, thank you! I made the comment more explicit, and am landing this now :)
