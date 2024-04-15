From: "jrick" <jrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Mon, 15 Apr 2024 22:14:29 +0000
Message-ID: <303733.c2057902166@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#issuecomment-2057902166
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing these errors building release-23.11 which look related to this backport.  I don't use akkoma or pleroma.

```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/whbaz13z7ag2wz9prrbs3xz34qrnry5r-lazy-options.json.drv^*'
error:
       … while evaluating attribute 'services.akkoma.config.":pleroma".":media_proxy".base_url'

         at /nix/store/qh92r1qsj83hq20a4r07m24v5bjjq26b-nixos/lib/make-options-doc/default.nix:94:63:

           93|
           94|   optionsNix = builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList);
             |                                                               ^
           95|

       … while evaluating attribute 'default'

         at /nix/store/4s6k687zxxfmd1qhwqggkv1vrwp103yq-lib/options.nix:326:11:

          325|         // optionalAttrs (opt ? defaultText || opt ? default) {
          326|           default =
             |           ^
          327|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (

       … while calling the 'addErrorContext' builtin

         at /nix/store/4s6k687zxxfmd1qhwqggkv1vrwp103yq-lib/options.nix:327:13:

          326|           default =
          327|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
             |             ^
          328|               renderOptionValue (opt.defaultText or opt.default)

       … while evaluating the default value of option `services.akkoma.config.":pleroma".":media_proxy".base_url`

       … from call site

         at /nix/store/4s6k687zxxfmd1qhwqggkv1vrwp103yq-lib/options.nix:328:15:

          327|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
          328|               renderOptionValue (opt.defaultText or opt.default)
             |               ^
          329|             );

       … while calling 'renderOptionValue'

         at /nix/store/4s6k687zxxfmd1qhwqggkv1vrwp103yq-lib/options.nix:365:23:

          364|   */
          365|   renderOptionValue = v:
             |                       ^
          366|     if v ? _type && v ? text then v

       error: attribute 'services' missing

       at /nix/store/qh92r1qsj83hq20a4r07m24v5bjjq26b-nixos/modules/services/web-apps/akkoma.nix:5:9:

            4| let
            5|   cfg = config.services.akkoma;
             |         ^
            6|   ex = cfg.config;
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```
