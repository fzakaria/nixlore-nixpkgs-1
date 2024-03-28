From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Thu, 28 Mar 2024 02:38:43 +0000
Message-ID: <299456.rc1542241866@nixpkgs.nixlore.dev>
In-Reply-To: <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev> <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#discussion_r1542241866
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -166,7 +166,7 @@ in
>            # Add everything if we want full console setup...
>            "/etc/kbd" = lib.mkIf cfg.earlySetup { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share"; };
>            # ...but only the keymaps if we don't
> -          "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };
> +          "/etc/kbd/keymaps" = { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };

```suggestion
          "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };
          "/etc/kbd/consolefonts" = lib.mkIf (!cfg.earlySetup && cfg.font != null) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/consolefonts"; };
```

The important part here is that `/etc/kbd/consolefonts` is currently not being included in the initrd.

See also: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2024304441
