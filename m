From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 16:52:18 +0000
Message-ID: <385040.rc2006072472@nixpkgs.nixlore.dev>
In-Reply-To: <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.patch.8a8b892cc1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006072472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -522,6 +564,25 @@ in
> [...]
> +            "nginx"
> +          ];
> +          checkConfigs = lib.concatMapStringsSep ", " (ws: "services.movim.${ws}") webServers;
> +        in
> +        {
> +          assertion = builtins.length (lib.lists.filter (ws: cfg.${ws} != null) webServers) <= 1;
> +          message = ''
> +            At most 1 web server virtual host configuration should be enabled

```suggestion
            At most 1 web server virtual host configuration must be enabled
```
