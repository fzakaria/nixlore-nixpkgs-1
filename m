From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 24 Mar 2025 08:29:12 +0000
Message-ID: <379731.rc2009697703@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2009697703
X-GitHub-Login: jtojnar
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

The `extraInit`. For example, masking the systemd unit will not have an effect on that.
