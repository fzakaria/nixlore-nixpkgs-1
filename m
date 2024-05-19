From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 19 May 2024 06:03:07 +0000
Message-ID: <310978.rc1605954428@nixpkgs.nixlore.dev>
In-Reply-To: <310978.rc1597572568@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev> <310978.rc1597572568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#discussion_r1605954428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -48,6 +59,12 @@
>        source = "${pkgs.gnome.gnome-keyring}/bin/gnome-keyring-daemon";
>      };
>  
> +    environment.extraInit = lib.mkIf cfg.enableSSHSupport ''

This `${builtins.getEnv "XDG_RUNTIME_DIR"}` is `$XDG_RUNTIME_DIR` in eval, not in activation.

The current way is not that bad though:

https://github.com/NixOS/nixpkgs/blob/8535fb92661f37ff9f0da3007fbc942f7d134b41/nixos/modules/services/security/yubikey-agent.nix#L48-L52
