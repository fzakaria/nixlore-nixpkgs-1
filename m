From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Fri, 03 May 2024 23:25:16 +0000
Message-ID: <307808.rc1589804127@nixpkgs.nixlore.dev>
In-Reply-To: <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589804127
X-GitHub-Login: nh2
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

Both paths above need quoting.
