From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Sat, 09 Mar 2024 23:41:04 +0000
Message-ID: <293117.rc1518687345@nixpkgs.nixlore.dev>
In-Reply-To: <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1518687345
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +    # see https://github.com/quexten/goldwarden/blob/main/cmd/setup_linux.go
> +    systemd.user.services.goldwarden = {
> +      description = "Goldwarden daemon";
> +      wantedBy = [ "graphical-session.target" ];
> +      after = [ "graphical-session.target" ];
> +      serviceConfig.ExecStart = "${lib.getExe cfg.package} daemonize";
> +    };

Necessary for ssh-agent functionality. 
```suggestion
    };
    
    environment.extraInit =
      ''
        if [ -z "$SSH_AUTH_SOCK" -a -n "$HOME" ]; then
          export SSH_AUTH_SOCK="$HOME/.goldwarden-ssh-agent.sock"
        fi
      '';
```
Inspired by the ssh-agent module. https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/programs/ssh.nix#L347-L352
