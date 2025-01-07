From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: Fix default log file for http:// hostnames
Date: Tue, 07 Jan 2025 17:51:36 +0000
Message-ID: <371802.rc1905847533@nixpkgs.nixlore.dev>
In-Reply-To: <371802.rc1905679773@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev> <371802.rc1905679773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802#discussion_r1905847533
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

Sure. With the fixed hash, the test runs fine.
