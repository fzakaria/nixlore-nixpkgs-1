From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rss-bridge: fix pool, add package, add webserver + test
Date: Tue, 11 Feb 2025 20:53:47 +0000
Message-ID: <379189.rc1951586876@nixpkgs.nixlore.dev>
In-Reply-To: <379189.patch.3cade1b5aca8@nixpkgs.nixlore.dev>
References: <379189@nixpkgs.nixlore.dev> <379189.patch.3cade1b5aca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379189#discussion_r1951586876
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -40,27 +60,30 @@ in
> [...]
>  
>        group = mkOption {
>          type = types.str;
> -        default = "nginx";
> +        default = if cfg.webserver == null then "rss-bridge" else cfg.webserver;
> +        defaultText = "{option}`config.services.rss-bridge.webserver` or \"rss-bridge\"";
>          description = ''
>            Group under which the web-application run.

```suggestion
          Group under which the web-application runs.
```
