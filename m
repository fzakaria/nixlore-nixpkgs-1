From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Tue, 28 Apr 2026 15:02:43 +0000
Message-ID: <299456.rc3155134284@nixpkgs.nixlore.dev>
In-Reply-To: <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev> <299456.patch.ed6c1b08f9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#discussion_r3155134284
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -167,6 +167,7 @@ in
>            "/etc/kbd" = lib.mkIf cfg.earlySetup { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share"; };
>            # ...but only the keymaps if we don't
>            "/etc/kbd/keymaps" = lib.mkIf (!cfg.earlySetup) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/keymaps"; };
> +          "/etc/kbd/consolefonts" = lib.mkIf (!cfg.earlySetup && cfg.font != null) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/consolefonts"; };

I recently tested the PR on new machine, and had cryptic failed vconsole setup when systemd stage1 was enabled. This fixed them. As did enabling `earlySetup`.
