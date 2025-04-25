From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 25 Apr 2025 08:08:19 +0000
Message-ID: <379731.rc2059766884@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2059766884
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

> I'm a bit opinionated on the whole "extraInit for env vars".
> 
> I think the nixos way of solving this problem would be to use `environment.variables.SSH_AUTH_SOCK` where each program that provides an agent will set their value at default priority. If multiple modules try to set at same prio, nix will yell at you at eval time and not silently race-condition at runtime whichever service activates first (which will change if a service crashes, fun!)
> 
> 
> 
> I've opened a PR to do this for the existing modules providing ssh agents (yubikey-agent, goldwarden, gnupg, and ofc ssh itself) https://github.com/NixOS/nixpkgs/pull/400878/files
> 
> 
> 
> 

This makes a lot of sense. It'd also make it possible to get the value of the variable itself in Nix code.

I definitely think that this is important, but I'd leave it to `extraInit` for now, until it gets merged (mostly for consistency)
