From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.4 -> 4.3.5, some polishing for the module
Date: Mon, 10 Mar 2025 18:59:34 +0000
Message-ID: <388690.rc1987859936@nixpkgs.nixlore.dev>
In-Reply-To: <388690.patch.0149780f3b72@nixpkgs.nixlore.dev>
References: <388690@nixpkgs.nixlore.dev> <388690.patch.0149780f3b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388690#discussion_r1987859936
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -128,8 +128,8 @@ let
>        jobClassLabel = toString ([""] ++ processCfg.jobClasses);
>        threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);
>      in {
> -      after = [ "network.target" "mastodon-init-dirs.service" ] ++ commonServices;
> -      requires = [ "mastodon-init-dirs.service" ] ++ commonServices;
> +      after = [ "network.target" "mastodon-init-dirs.service" ];
> +      requires = [ "mastodon-init-dirs.service" ];

This will disrupt the order in which the necessary services are started.
