From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Mon, 07 Jul 2025 11:12:26 +0000
Message-ID: <417247.rc2189746023@nixpkgs.nixlore.dev>
In-Reply-To: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev> <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#discussion_r2189746023
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,40 +84,72 @@ caddy.overrideAttrs (
> [...]
> -            echo "  specified: \"$base@$specified\""
> -            echo "  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream"
> +          if [[ "$plugin" == *"="* ]]; then
> +            echo "Plugin with alias \"$plugin\" not found in build:"
> +            echo "  specified: \"$plugin\""
> +            echo "  The check looks for the replacement module \"''${plugin#*=}\" in the build output."
> +            echo "  This replacement module was not found:"
> +            echo "  - if you are using `go.mod` alias or other advanced usage(s), set `doInstallCheck = false` or write your own `installCheckPhase` in `caddy.withPlugins` call"

```
       > Running phase: installCheckPhase
       > Plugin with alias "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@1de4cf24d747" not found in build:
       >   specified: "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@1de4cf24d747"
       >   The check looks for the replacement module "github.com/oltdaniel/caddy-dns-netcup@1de4cf24d747" in the build output.
       >   This replacement module was not found:
       > /nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1810: go.mod: command not found
       > /nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1810: doInstallCheck: command not found
       > /nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1810: caddy.withPlugins: command not found
       >   - if you are using  alias or other advanced usage(s), set  or write your own no Makefile or custom installCheckPhase, doing nothing in  call
       >   - if you are sure this error is caused by packaging, or caused by caddy/xcaddy, raise an issue with nixpkgs or upstream
```
`go.mod`, `doInstallCheck = false`, etc. are not properly escaped
