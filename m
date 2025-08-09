From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 09 Aug 2025 14:14:21 +0000
Message-ID: <416148.rc2264750530@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2262831832@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2262831832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2264750530
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +          http = {
> +            endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
> +            pollInterval = "5s";
> +          };
> +        };
> +        experimental.plugins.badger = {
> +          moduleName = "github.com/fosrl/badger";
> +          version = "v1.1.0";

> While I’d prefer the plugin to come from the store, my more immediate concern is how this version will be managed.

I assumed we'd occasionally update it here and Traefik will update it from https://plugins.traefik.io.

However, that [might not be necessary](https://plugins.traefik.io/install):
> ### Local Mode
> 
> Traefik also offers a local mode that can be used for:
> 
> - Using private plugins that are not hosted on GitHub
> - Testing the plugins during their development
> 
> To use a plugin in local mode, the Traefik static configuration must define the module name (as is usual for Go packages) and a path to a [Go workspace](https://golang.org/doc/gopath_code.html#Workspaces), which can be the local GOPATH or any directory.
> 
> The plugins must be placed in ./plugins-local directory, which should be in the working directory of the process running the Traefik binary. The source code of the plugin should be organized as follows:
> 
> ```tree
> ./plugins-local/
>     └── src
>         └── github.com
>             └── traefik
>                 └── plugindemo
>                     ├── demo.go
>                     ├── demo_test.go
>                     ├── go.mod
>                     ├── go.sum
>                     ├── LICENSE
>                     ├── Makefile
>                     ├── readme.md
>                     └── vendor
>                         ├── github.com
>                         │   └── traefik
>                         │       └── genconf
>                         │           ├── dynamic
>                         │           │   ├── config.go
>                         │           │   ├── http_config.go
>                         │           │   ├── marshaler.go
>                         │           │   ├── middlewares.go
>                         │           │   ├── plugins.go
>                         │           │   ├── tcp_config.go
>                         │           │   ├── tls
>                         │           │   │   ├── certificate.go
>                         │           │   │   └── tls.go
>                         │           │   ├── types
>                         │           │   │   ├── domains.go
>                         │           │   │   └── tls.go
>                         │           │   └── udp_config.go
>                         │           └── LICENSE
>                         └── modules.txt
> ```
