From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 20:58:18 +0000
Message-ID: <379731.rc2124915050@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2124915050
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,56 @@
> [...]
> +    };
> +
> +    # Set SSH_AUTH_SOCK in session environment since not all DEs/display managers will use environment variables from systemd
> +    environment.extraInit = ''
> +      if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
> +        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
> +      fi
> +    '';

This doesn't seem right to me. `environment.extraInit` sets up the global environment, and `gcr-ssh-agent.service` and `gcr-ssh-agent.socket` are a per-user service and socket respectively.
