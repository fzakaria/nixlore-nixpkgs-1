From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 11:36:46 +0000
Message-ID: <379731.rc2120880987@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2120880987
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    warnings = lib.optionals (cfg.enable && config.programs.ssh.startAgent) [
> +      ''
> +        You have enabled both `programs.ssh.startAgent` and `services.gnome.gcr-ssh-agent.enable`.

Tip: you can interpolate actual options to string to avoid having to manually type out the option path:

```suggestion
        You have enabled both `${options.programs.ssh.startAgent}' and `${options.services.gnome.gcr-ssh-agent.enable}'.
```

This works best when you have an `opts` alias similar to `cfg`:

```nix
let
  cfg = config.services.gnome.gcr-ssh-agent;
  opts = options.services.gnome.gcr-ssh-agent;
  sshCfg = config.programs.ssh;
  sshOpts = options.programs.ssh;
in
```

However it only works for _actual_ options declared in this module eval; i.e. it doesn't work for attrs of an option's value, an attr containing a set of options, or for suboptions of a submodule eval. I.e. it works for any option you can inspect directly via the `options` set.

Under the hood, each option has a `__toString` attr which calls `showOption loc`, where `loc` is the option's `loc` attr.

To be clear, I'm not asking you to change this code (unless you want to). Instead I'm sharing a titbit of info that (hopefully) may be helpful at some point in the future!
