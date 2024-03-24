From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: The option `services.nextcloud.phpOptions' is used but not defined.
Date: Sun, 24 Mar 2024 17:41:24 +0000
Message-ID: <298694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298694
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

not my exhaustive nextcloud config but a good chuink
```
  services.nextcloud = {
   # .enable
   previewGenerator = true;
   hostName = secrets.jakku.hostname;
   https = false;
   package = pkgs.nextcloud27; # tried with 28 to the same avail

    # New option since NixOS 23.05
    caching = {
      apcu = true;
      redis = true;
      memcached = false;
    };
    # caching.redis = true;

    # use default redis config for small servers
    configureRedis = true;

    appstoreEnable = true;
    extraAppsEnable = lib.mkForce false;

    database.createLocally = true;

    config = {
      # we choose postgres because it's faster
      dbtype = "pgsql";

      defaultPhoneRegion = "FR";

      # Further forces Nextcloud to use HTTPS, useful when behind proxy
      overwriteProtocol = "https";
    };

    extraApps = with config.services.nextcloud.package.packages.apps; {
     # inherit news; # removed 'cos gives a wrong error
     inherit
      memories 
      previewgenerator 
      # maps
      # calendar
      ;

    };

  };



```
Then I try to build my config
` nix build .#nixosConfigurations.myNextcloudServer.config.system.build.toplevel`
error: The option `services.nextcloud.phpOptions' is used but not defined.

### Build log
```
       … while evaluating attribute 'text' of derivation 'nextcloud-occ'
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/pkgs/build-support/trivial-builders/default.nix:103:16:
          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          104|         passAsFile = [ "text" ]

       … while evaluating derivation 'php-with-extensions-8.2.17'
         whose name attribute is located at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'php-with-extensions-8.2.17'
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/pkgs/build-support/trivial-builders/default.nix:68:16:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'php-extra-init-8.2.17.ini'
         whose name attribute is located at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'text' of derivation 'php-extra-init-8.2.17.ini'
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/pkgs/build-support/trivial-builders/default.nix:103:16:
          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          104|         passAsFile = [ "text" ]

       … from call site
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/nixos/modules/services/web-apps/nextcloud.nix:76:19:
           75|       ++ cfg.phpExtraExtensions all; # Enabled by user
           76|     extraConfig = toKeyValue cfg.phpOptions;
             |                   ^
           77|   };

       … while calling anonymous lambda
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/generators.nix:134:6:
          133|         else k: v: [ (mkLine k v) ];
          134|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |      ^
          135|

       … from call site
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/generators.nix:134:41:
          133|         else k: v: [ (mkLine k v) ];
          134|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |                                         ^
          135|

       … while calling 'mapAttrsToList'
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/attrsets.nix:648:5:
          647|     # Attribute set to map over.
          648|     attrs:
             |     ^
          649|     map (name: f name attrs.${name}) (attrNames attrs);

       … from call site
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/nixos/modules/services/web-apps/nextcloud.nix:76:30:
           75|       ++ cfg.phpExtraExtensions all; # Enabled by user
           76|     extraConfig = toKeyValue cfg.phpOptions;
             |                              ^
           77|   };

       … while calling anonymous lambda
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/attrsets.nix:749:18:
          748|         mapAttrs
          749|           (name: value:
             |                  ^
          750|             if isAttrs value && cond value

       … from call site
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/attrsets.nix:752:18:
          751|             then recurse (path ++ [ name ]) value
          752|             else f (path ++ [ name ]) value);
             |                  ^
          753|     in

       … while calling anonymous lambda
         at /nix/store/7hcjv6g1r7vdcjr095759z9wax4bw03v-source/lib/modules.nix:242:72:
          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `services.nextcloud.phpOptions':

       error: The option `services.nextcloud.phpOptions' is used but not defined.

```
### Additional context
This is from a fork of unstable but I dont seem to have changed anything nextcloud related.

If I add a default
```
    phpOptions = mkOption {
      type = with types; attrsOf (oneOf [ str int ]);
      default = defaultPHPSettings; # ADDED THIS
      defaultText = literalExpression (generators.toPretty { } defaultPHPSettings);
```
then it proceeds.

It's a bit strange since it is seemingly set here:
```
      services.nextcloud.phpOptions = mkMerge [
        (mapAttrs (const mkOptionDefault) defaultPHPSettings)
        {
```
### Notify maintainers

### Metadata

unstable

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298694
