From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: Fix default log file for http:// hostnames
Date: Tue, 07 Jan 2025 16:57:24 +0000
Message-ID: <371802.rc1905784039@nixpkgs.nixlore.dev>
In-Reply-To: <371802.rc1905679773@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev> <371802.rc1905679773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802#discussion_r1905784039
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
> @@ -58,7 +58,7 @@ in
>      logFormat = mkOption {
>        type = types.lines;
>        default = ''
> -        output file ${cfg.logDir}/access-${config.hostName}.log
> +        output file ${cfg.logDir}/access-${lib.replaceStrings [ "/" ] [ "_" ] config.hostName}.log

You're right. That would give us nicer filenames for sure. If someone defines `http://example.com` and `https://example.com`, both of them would go to `access-example.com.log` (does Caddy open the file twice then and does it do proper locking? - edit: [looks like it deduplicates loggers by file name here](https://github.com/caddyserver/caddy/blob/1bd567d7ad41d5509e2aa60cf36e749f195ad83c/logging.go#L240)). A catch-all written as just `https://` is apparently also allowed and would be `access-.log` then.

I'm open for both options. We really just need a default that works, since it's very easy to provide a custom log file name anyways.
