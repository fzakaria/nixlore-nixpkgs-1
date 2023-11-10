From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: do not eat Let's Encrypt's request limits if misconfigured on first try
Date: Fri, 10 Nov 2023 12:27:03 +0000
Message-ID: <266155.rc1389333728@nixpkgs.nixlore.dev>
In-Reply-To: <266155.patch.74bcc89ff51c@nixpkgs.nixlore.dev>
References: <266155@nixpkgs.nixlore.dev> <266155.patch.74bcc89ff51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266155#discussion_r1389333728
X-GitHub-Login: osnyx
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

As there are several rate limits imposed by Let's Encrypt, it might make sense to point out that you're specifically referring to the [Failed Validation Limit](https://letsencrypt.org/docs/failed-validation-limit/) here. The important thing about that particular limit is that its scope is local and restricted to "failures per account, per hostname, per hour" – so indeed just scoped on this individual certificate renewal job of this systemd unit.

I was wondering whether the concurrency level of cert renewal needs to be factored in when calculating the restart interval, but this is __not__ necessary as stated above.

I'm fine with your approach.
