From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Thu, 30 Nov 2023 20:38:02 +0000
Message-ID: <270522.rc1411234949@nixpkgs.nixlore.dev>
In-Reply-To: <270522.rc1406962268@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev> <270522.rc1406962268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#discussion_r1411234949
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -648,6 +649,15 @@ in {
>                cfg.sidekiqProcesses));
>          message = "There must be exactly one Sidekiq queue in services.mastodon.sidekiqProcesses with jobClass \"scheduler\".";
>        }
> +      {
> +        assertion = cfg.streamingProcesses != null;
> +        message = ''
> +          {option}`services.mastodon.streamingProcesses` needs to be explicitly defined

Thx. Will keep this in midn until the next time, for this PR I've decided to fully drop the assertions again.
