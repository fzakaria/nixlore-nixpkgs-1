From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 19:08:55 +0000
Message-ID: <379731.rc2121952912@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121928178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121952912
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,52 @@
> [...]
> +    assertions = lib.singleton {
> +      assertion = !sshCfg.startAgent;
> +      message = ''
> +        `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
> +        These options conflict because only one ssh agent can be installed at a time.'';
> +    };
> +
> +    systemd.packages = [ cfg.package ];

This is the exact git branch I am using for testing, as well as commands included:
```console
╭╴nezia at …/nixpkgs on 󰊢 repl… (󰏗  ) 
╰─󰁔 git status                               
On branch replace-gnome-keyring-with-gcr
Your branch is up to date with 'origin/replace-gnome-keyring-with-gcr'.

nothing to commit, working tree clean

╭╴nezia at …/nixpkgs on 󰊢 repl… (󰏗  ) 
╰─󰁔 git branch
  add-local-nixpkgs-manual
  fix-bolt-launcher
  master
  nixos-unstable
* replace-gnome-keyring-with-gcr
  try-new-changes

╭╴nezia at …/nixpkgs on 󰊢 repl… (󰏗  ) 
╰─󰁔❮ sudo nixos-rebuild test --flake ~/.config/flocon --override-input nixpkgs ~/Projects/nix/nixpkgs 
```
