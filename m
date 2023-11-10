From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix`: check fallback paths
Date: Fri, 10 Nov 2023 18:52:57 +0000
Message-ID: <266347.rc1389780622@nixpkgs.nixlore.dev>
In-Reply-To: <266347.patch.4105d387f4ea@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev> <266347.patch.4105d387f4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347#discussion_r1389780622
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -112,6 +113,41 @@ let
> [...]
> +    { nix-fallback-paths =
> +        runCommand "test-nix-fallback-paths-version-equals-nix-stable" {
> +          paths = lib.concatStringsSep "\n" (builtins.attrValues (import ../../../../nixos/modules/installer/tools/nix-fallback-paths.nix));
> +        } ''
> +          # From nix test suite
> +          grepQuietInverse() {
> +            ! grep "$@" > /dev/null
> +          }

```suggestion
```

Unused
