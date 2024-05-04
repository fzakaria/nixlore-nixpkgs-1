From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 18:34:20 +0000
Message-ID: <307808.rc1590075586@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589858281@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589858281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1590075586
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,91 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.users.quickwit = {
> +      description = "Quickwit daemon user";
> +      isSystemUser = true;
> +      group = "quickwit";
> +    };
> +    users.groups.quickwit = {};
> +    system.activationScripts.makeQuickwitDir = ''

Hum this is weird to me though it's called tmpfiles. 
https://search.nixos.org/options?channel=23.11&show=systemd.tmpfiles.rules&from=0&size=50&sort=relevance&type=packages&query=systemd.tmpfiles.rules it's says it's for volatile dir and data dir is everything but volatile.
