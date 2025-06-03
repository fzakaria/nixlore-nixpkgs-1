From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 20:16:05 +0000
Message-ID: <379731.rc2124849627@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121495765@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121495765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2124849627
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

I would like them to be an orthogonal PR that adds global assertions for all of the ssh agents, I think its fine to leave as is
