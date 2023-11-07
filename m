From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:32:01 +0000
Message-ID: <265857.rc1384708748@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384708748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -10,77 +10,106 @@ let
> [...]
> +      # Because of various issues Invidious must be restarted often, at least once a day, ideally
> +      # every hour.
> +      # This option enables the automatic restarting of the Invidious instance.
> +      # To ensure multiple instances of Invidious are not restarted at the exact same time, a
> +      # randomized extra offset of up to 5 minutes is added.
> +      Restart = lib.mkDefault "always";
> +      RuntimeMaxSec = lib.mkDefault "1h";
> +      RuntimeRandomizedExtraSec = lib.mkDefault "5min";

Very important to prevent dribble down effects!
