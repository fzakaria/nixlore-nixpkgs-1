From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: do homedir management with systemd.tmpfiles
Date: Sun, 04 Aug 2024 17:46:46 +0000
Message-ID: <332050.rc1703320663@nixpkgs.nixlore.dev>
In-Reply-To: <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
References: <332050@nixpkgs.nixlore.dev> <332050.patch.befd3c309257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332050#discussion_r1703320663
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -327,15 +332,23 @@ in
> [...]
> +    systemd.tmpfiles.rules = [
> +      # create cache and data directories
> +      "d ${smokepingHome}/cache 0750 ${cfg.user} ${cfg.user}"
> +      "d ${smokepingHome}/data 0750 ${cfg.user} ${cfg.user}"
> +      # create symlings
> +      "L+ ${smokepingHome}/css - - - - ${cfg.package}/htdocs/css"
> +      "L+ ${smokepingHome}/js - - - - ${cfg.package}/htdocs/js"
> +      "L+ ${smokepingHome}/smokeping.fcgi - - - - ${cgiHome}"

Would it be possible to avoid those symlinks altogether by having those paths in the nginx configuration directly? Could probably also do the same for the cache and data directory too.

(Though that would be an extra improvement/simplification, not required.)
