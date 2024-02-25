From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: merge unit options as lists when at least one value is a list
Date: Sun, 25 Feb 2024 00:28:08 +0000
Message-ID: <290946.rc1501719350@nixpkgs.nixlore.dev>
In-Reply-To: <290946.rc1501687047@nixpkgs.nixlore.dev>
References: <290946@nixpkgs.nixlore.dev> <290946.rc1501687047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290946#discussion_r1501719350
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -49,6 +49,40 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +        { StateDirectory = "test-options-merging/foo"; }
> +        { StateDirectory = ["test-options-merging/bar"]; }
> +      ];
> +    };
> +
> +    systemd.services.test-options-merging-conflict = {
> +      enable =
> +        assert !(builtins.tryEval (config.systemd.services.test-options-merging-conflict.serviceConfig.StateDirectory)).success;

You're most definitively right. And yes there was a trick here with the underlying assumption that the broken unit will not be used due to `enable=false`.
I glanced over `pkgs/test/` yesterday but did not found enough supporting material to be sure that it could be done properly, due to the need to access the nixos machinery from the pkgs machinery. I took a second look and came up with something cleaner and faster, so thank you for insisting ;-)
