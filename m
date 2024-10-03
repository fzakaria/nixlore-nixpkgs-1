From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 03 Oct 2024 12:22:33 +0000
Message-ID: <345913.rc1786128070@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.a047c98140f3@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.a047c98140f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1786128070
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -209,15 +209,14 @@ in
> [...]
> -              options.serverName = {
> -                default = "radicle-${config.networking.hostName}.${config.networking.domain}";
> -                defaultText = "radicle-\${config.networking.hostName}.\${config.networking.domain}";
> -              };
> -            }
> -          ));
> +          type = lib.types.nullOr (lib.types.submodule
> +            (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }));

A minor improvement for error messages would be:

```suggestion
            (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
```

However, it seems that these modules are forwarding an arbitrary set of option values as config definitions, thereby losing dynamic behavior and potentially causing problems in `services.nginx` as priorities like `mkForce` are lost.
The right solution here would be to use a type that represents these definitions etc, without computing the `config` fixpoint or any definition merging before its use in `services.nginx`.

```nix
  type = lib.types.nullOr lib.types.deferredModule;
```
