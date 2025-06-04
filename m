From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Wed, 04 Jun 2025 20:03:49 +0000
Message-ID: <379731.rc2127349180@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2124915050@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2124915050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2127349180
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

Following up on this, I see when booting in that I have the right environment variable set. I still don't really like it but I think that's my environment variable hating.
