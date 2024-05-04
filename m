From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 18:27:50 +0000
Message-ID: <307808.rc1590072327@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589804127@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589804127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1590072327
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,74 @@
> [...]
> +      description = "Quickwit daemon user";
> +      isSystemUser = true;
> +      group = "quickwit";
> +    };
> +    users.groups.quickwit = {};
> +    system.activationScripts.makeQuickwitDir = ''
> +      mkdir -p ${cfg.settings.data_dir}
> +      chown -R quickwit:quickwit ${cfg.settings.data_dir}

This works. 
I'm testing the full setup each time (with nixos-vm).
