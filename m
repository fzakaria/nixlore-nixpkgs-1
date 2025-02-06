From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 14:26:59 +0000
Message-ID: <379731.rc1944822409@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1944822409
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,30 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.gcr_4 ];
> +
> +    environment.extraInit = ''
> +      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then

I have been told that `ExecStartPost=-/usr/bin/systemctl --user set-environment SSH_AUTH_SOCK=%t/gcr/ssh` might not set it for the rest of the session in most non-gnome setups, but I might be wrong. This is why I did it like this. I'd be welcome to remove if it does though
