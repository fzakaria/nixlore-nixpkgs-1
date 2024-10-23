From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Wed, 23 Oct 2024 18:34:56 +0000
Message-ID: <345913.rc1813336997@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1786128070@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1786128070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1813336997
X-GitHub-Login: SuperSandro2000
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

It evaluates, no idea how to test this though. I don't have any of the modules in here set up.

Also no idea how to use deferredModule here. Just replacing submodule yields an error:

```
lazy-options.json>        error: attempt to call something which is not a function but a set
lazy-options.json>
lazy-options.json>        at /nix/store/54wv4qcvzlxg98v3n8asy27bfxviycca-nixos/modules/services/misc/radicle.nix:212:36:
lazy-options.json>
lazy-options.json>           211|           # Type of a single virtual host, or null.
lazy-options.json>           212|           type = lib.types.nullOr (lib.types.deferredModule
lazy-options.json>              |                                    ^
lazy-options.json>           213|             (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
lazy-options.json> Cacheable portion of option doc build failed.
lazy-options.json> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
lazy-options.json>
lazy-options.json> Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
lazy-options.json>
error: build of '/nix/store/kysl1q2mkcbq80gssnsxjbfw2m8qyyd8-lazy-options.json.drv' on 'ssh-ng://amy.dse.in.tum.de' failed: builder for '/nix/store/kysl1q2mkcbq80gssnsxjbfw2m8qyyd8-lazy-options.json.drv' failed with exit code 1;
```
and without sandbox:
```
 ➜ NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
error:
       … while calling the 'deepSeq' builtin
         at /home/sandro/src/nixpkgs3/lib/customisation.nix:415:7:
          414|     in if drv == null then null else
          415|       deepSeq drv' drv';
             |       ^
          416|

       … while evaluating the attribute 'outPath'
         at /home/sandro/src/nixpkgs3/lib/customisation.nix:404:13:
          403|           value = commonAttrs // {
          404|             outPath = output.outPath;
             |             ^
          405|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attempt to call something which is not a function but a set: { _type = "option-type"; check = «thunk»; deprecationMessage = null; description = «thunk»; descriptionClass = "noun"; emptyValue = «thunk»; functor = «thunk»; getSubModules = «thunk»; getSubOptions = «thunk»; merge = «thunk»; «4 attributes elided» }
       at /home/sandro/src/nixpkgs3/nixos/modules/services/misc/radicle.nix:212:36:
          211|           # Type of a single virtual host, or null.
          212|           type = lib.types.nullOr (lib.types.deferredModule
             |                                    ^
          213|             (lib.modules.importApply ../web-servers/nginx/vhost-options.nix { inherit config lib; }));
```
