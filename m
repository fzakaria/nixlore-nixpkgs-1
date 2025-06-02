From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 18:58:07 +0000
Message-ID: <379731.rc2121936198@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121928178@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121936198
X-GitHub-Login: philiptaron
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

I'm super leery of encoding specific outputs like this, especially when the derivation is user-specifiable. Instead, use `lib.getLib` or `lib.getDev` (etc) to get the output that's right.
