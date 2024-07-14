From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sun, 14 Jul 2024 21:45:28 +0000
Message-ID: <307068.c2227491849@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2227491849
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build failure (`/nix/store/v2c43js97ks0z4afpg44m2li8d39h082-lazy-options.json.drv`) that I think is related to this PR. 

```
error:
       … while evaluating attribute 'boot.initrd.systemd.enableTpm2'

         at /nix/store/r2b760s2ks0xcjiv0rnwbcpr6fcn5i08-nixos/lib/make-options-doc/default.nix:167:63:

          166|
          167|   optionsNix = builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList);
             |                                                               ^
          168|

       … while evaluating attribute 'default'

         at /nix/store/ish82x3mrhxiajq4h10rd1q4kfbqfj1l-lib/options.nix:344:11:

          343|         // optionalAttrs (opt ? defaultText || opt ? default) {
          344|           default =
             |           ^
          345|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (

       … while calling the 'addErrorContext' builtin

         at /nix/store/ish82x3mrhxiajq4h10rd1q4kfbqfj1l-lib/options.nix:345:13:

          344|           default =
          345|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
             |             ^
          346|               renderOptionValue (opt.defaultText or opt.default)

       … while evaluating the default value of option `boot.initrd.systemd.enableTpm2`

       … from call site

         at /nix/store/ish82x3mrhxiajq4h10rd1q4kfbqfj1l-lib/options.nix:346:15:

          345|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
          346|               renderOptionValue (opt.defaultText or opt.default)
             |               ^
          347|             );

       … while calling 'renderOptionValue'

         at /nix/store/ish82x3mrhxiajq4h10rd1q4kfbqfj1l-lib/options.nix:383:23:

          382|   */
          383|   renderOptionValue = v:
             |                       ^
          384|     if v ? _type && v ? text then v

       error: attribute 'boot' missing

       at /nix/store/r2b760s2ks0xcjiv0rnwbcpr6fcn5i08-nixos/modules/system/boot/systemd/initrd.nix:19:9:

           18|
           19|   cfg = config.boot.initrd.systemd;
             |         ^
           20|
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
```

Everything else builds.

The final line is this advice:

> Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.

Having tried this, it does not work.
