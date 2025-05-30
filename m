From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 30 May 2025 22:41:37 +0000
Message-ID: <379731.rc2116831292@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116831292
X-GitHub-Login: MattSturgeon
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

Cross posting @nezia1's [reply from wrong thread](https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116828369) :slightly_smiling_face: 

> > Does this need to block the PR?
> 
> It did seem like a non-issue to me, considering that this would make it work on more or less every display manager/DE. Unsure of what else we could do to ensure that this gets set, but I believe this is our best course of action
