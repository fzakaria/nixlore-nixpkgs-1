From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Wed, 25 Oct 2023 08:30:45 +0000
Message-ID: <262915.rc1371363296@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1371341015@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1371341015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1371363296
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,149 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.hooks != [ ] || cfg.emailRecipients != [ ]
> +          || builtins.any (x: builtins.elem x cfg.extraFlags) [ "-stdout" "-email" "-watchlist" ];
> +        message = "You must specify at least one hook or email recipient for Cert Spotter";
> +      }
> +      {
> +        assertion = (cfg.emailRecipients != [ ]) -> (cfg.sendmailPath != "/run/current-system/sw/bin/false");

ok, I made it so `sendmailPath` is now null if no wrapper is configured, and you can set it to `/run/current-system/sw/bin/false` manually
