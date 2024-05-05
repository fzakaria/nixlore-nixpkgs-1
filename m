From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sun, 05 May 2024 19:20:25 +0000
Message-ID: <307808.rc1590393367@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589804127@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589804127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1590393367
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

@tcheronneau The fact that it works for you doesn't make it correct.

The path needs quoting because it is incorrect otherwise.

If you set (do not try this) `data_dir = "/ my folder containing a space";`, the above will `chown` `/` due to lack of quoting; if the command was `rm -r`, this would delete your whole computer.
