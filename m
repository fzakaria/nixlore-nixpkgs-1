From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 16:14:13 +0000
Message-ID: <380731.rc2424486584@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424220951@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424220951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424486584
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.beszel-agent = {

> Probably no need to expose `EXTRA_FILESYSTEMS` unless we have a sane default for it or expect most users to want to set it.

So just the two `_FILE` options

> On a second note, any chance the key could be provisioned programmatically somehow? Or is it one of those things where you just have to use the GUI? It would be kinda nice to have a nixos test for all of this...

There is a way to do so via the CLI:
```
Usage: beszel-agent [command] [flags]

Commands:
  health    Check if the agent is running
  help      Display this help message
  update    Update to the latest version
  version   Display the version

Flags:
  -key string
        Public key(s) for SSH authentication
  -listen string
        Address or port to listen on
```
But I am not sure if it is feasible.
