From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 14:31:10 +0000
Message-ID: <379731.rc2121335422@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2120943203@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2120943203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121335422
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

> the eval will only throw this specific assertion if it encounters it first, so it really does not matter as much as warnings IMO

Not quite. The `assertions` option is subtly different to using a `throw` or `assertion` directly in your code. The `assertions` option is checked when evaluating `config.system.build.toplevel` (the main output of a nixos configuration), and _all_ failing assertions are printed by a single `throw` expression.

See [`lib.assertions.checkAssertWarn`](https://github.com/NixOS/nixpkgs/blob/85483670efc2432d489408169bebbdd59117d151/lib/asserts.nix#L146-L200)
