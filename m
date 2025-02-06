From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 19:07:55 +0000
Message-ID: <379731.rc1945279466@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1945279466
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

There should be no need for any sourcing – systemd should start [`default.target`](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#default.target1), which should start this service and then the DE, the latter should, as a child process, automatically inherit the environment.

If some DE needs this hack, it should go to its module. But preferably, we should find out what is wrong in its activation sequence and fix that.
