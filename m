From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 12 May 2024 10:51:54 +0000
Message-ID: <310978.rc1597610919@nixpkgs.nixlore.dev>
In-Reply-To: <310978.rc1597572568@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev> <310978.rc1597572568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#discussion_r1597610919
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
> @@ -48,6 +59,12 @@
>        source = "${pkgs.gnome.gnome-keyring}/bin/gnome-keyring-daemon";
>      };
>  
> +    environment.extraInit = lib.mkIf cfg.enableSSHSupport ''

At first I was trying to use something like this:
```
environment.sessionVariables = {
  SSH_AUTH_SOCK = "${builtins.getEnv "XDG_RUNTIME_DIR"}/keyring/ssh";
};
```
Then I relied on what is done with SSH and GnuPG, I thought it was a better practice.
