From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 12:02:37 +0000
Message-ID: <379731.rc2120943203@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2120943203
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    warnings = lib.optionals (cfg.enable && config.programs.ssh.startAgent) [
> +      ''
> +        You have enabled both `programs.ssh.startAgent` and `services.gnome.gcr-ssh-agent.enable`.
> +        Enabling both of these options will cause undefined behavior (based on which of these options get

IMO this implies it should be an assertion, not a warning. Known cases of undefined behaviour shouldn't be supported IMO.

I'd propose having something like this:

```nix
assertions = lib.singleton {
  assertion = cfg.enable && config.programs.ssh.startAgent;
  message = ''
    `${options.programs.ssh.startAgent}' and `${opts.enable}' cannot both be enabled at the same time.
    These options conflict because only one ssh agent can be installed at a time.'';
};
```

Maybe also `showFiles` or `showDefs` so users know _where_ they enabled the options? Although **I can't come up with a suggestion** that doesn't make the assertion text unreasonably long:

```nix
assertions = lib.singleton {
  assertion = cfg.enable && config.programs.ssh.startAgent;
  message = ''
    `${sshOpts.startAgent}' (defined in ${lib.showFiles sshOpts.startAgent.files}) and `${opts.enable}' (defined in ${lib.showFiles opts.enable.files}) cannot both be enabled at the same time.
    These options conflict because only one ssh agent can be installed at a time.'';
};
```
