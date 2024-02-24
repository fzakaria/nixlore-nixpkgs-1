From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: merge unit options as lists when at least one value is a list
Date: Sat, 24 Feb 2024 19:35:20 +0000
Message-ID: <290946.rc1501687047@nixpkgs.nixlore.dev>
In-Reply-To: <290946@nixpkgs.nixlore.dev>
References: <290946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290946#discussion_r1501687047
X-GitHub-Login: aszlig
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

Ultimately that's for the @NixOS/systemd team to decide, but adding tests like this by abusing VM tests is really asking forl trouble since it also relies on internals (eg. lazy eval of services based on `enabled`). While I'm not sure whether `pkgs/test/systemd.nix` is the best location for that, it's IMHO better than having it here.
