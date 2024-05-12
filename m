From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 07:38:30 +0000
Message-ID: <310978.rc1597572568@nixpkgs.nixlore.dev>
In-Reply-To: <310978.patch.f27533c6c216@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev> <310978.patch.f27533c6c216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#discussion_r1597572568
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -48,6 +59,12 @@
>        source = "${pkgs.gnome.gnome-keyring}/bin/gnome-keyring-daemon";
>      };
>  
> +    environment.extraInit = lib.mkIf cfg.enableSSHSupport ''

Hmm. Is there no easy way to express this with `environment.sessionVariables` or `environment.variables`?
