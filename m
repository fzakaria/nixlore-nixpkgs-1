From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Tue, 28 Nov 2023 01:17:11 +0000
Message-ID: <270522.rc1406962268@nixpkgs.nixlore.dev>
In-Reply-To: <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev> <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#discussion_r1406962268
X-GitHub-Login: pennae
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

assertion messages are plain text, not formatted like documentation (even if the other assertions here suggest that). ``` `foo` ``` strings are commonly understood, but the `{option}` tag will probably confuse people
