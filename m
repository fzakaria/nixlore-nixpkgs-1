From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 15:53:30 +0000
Message-ID: <379731.rc2121574164@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121495765@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121495765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121574164
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = lib.singleton {
> +      assertion = !sshCfg.startAgent;
> +      message = ''
> +        `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
> +        These options conflict because only one ssh agent can be installed at a time.'';

What we could also do, to avoid repeating this piece of code everywhere, is like @MattSturgeon suggested, put it in a module without a `mkIf` block (I'm thinking the openssh module, as it's the "default" ssh agent). This would allow to avoid copy pasting the assertions everywhere, and will allow us to only change it in one place when a new ssh agent gets added.
