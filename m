From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 19:17:21 +0000
Message-ID: <317741.rc1630097309@nixpkgs.nixlore.dev>
In-Reply-To: <317741.rc1630020484@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev> <317741.rc1630020484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#discussion_r1630097309
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  tags = [
> +    "nonetwork" # disable network tests
> +    "nodocker" # disable docker tests
> +    "netgo"
> +    "builtinassets"
> +    "promtail_journal_enabled"
> +  ];

i grepped the repo, there's still a bunch of build flags in various files:

```

internal/component/remote/vault/vault_test.go
1://go:build !nodocker

internal/static/integrations/cadvisor/cadvisor_test.go
1://go:build !nonetwork && !nodocker && linux

internal/tools/packaging_test/environment_test.go
1://go:build !nonetwork && !nodocker && !race && packaging
2:// +build !nonetwork,!nodocker,!race,packaging

internal/tools/packaging_test/alloy_linux_packages_test.go
1://go:build !nonetwork && !nodocker && !race && packaging
2:// +build !nonetwork,!nodocker,!race,packaging
```

so it's probably intentional?
