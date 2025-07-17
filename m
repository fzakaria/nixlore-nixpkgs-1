From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 17 Jul 2025 15:37:41 +0000
Message-ID: <347353.rc2213689968@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2213689968
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,291 @@
> [...]
> +      # it should look like a path.
> +      check = it: lib.isString it && lib.types.path.check it;
> +    }
> +  );
> +
> +  startupScript =
> +    arg:
> +    if cfg.secretFiles == { } then

One more potential issue I have encountered.

When `secretFiles` is undefined, final value for `systemd.services.linkwarden.serviceConfig.ExecStart` looks like `/nix/store/0c4k03564qy4zjbh2ihjww79aypmba05-linkwarden-2.11.3/bin/linkwarden ` (note traling space) and it causes following evaluation error

```
error:
       … while checking flake output 'nixosConfigurations'
         at /nix/store/yyryn8ykgan4cfxf7f3yfwbgpm35q1dc-source/flake.nix:257:7:
          256|
          257|       nixosConfigurations = {
             |       ^
          258|         bifrost = mkNixosConfiguration {

       … while checking the NixOS configuration 'nixosConfigurations.niflheim'
         at /nix/store/yyryn8ykgan4cfxf7f3yfwbgpm35q1dc-source/flake.nix:266:9:
          265|
          266|         niflheim = mkNixosConfiguration {
             |         ^
          267|           hostModules = [

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/x5d66axrflrhrgjvipf9l8i9imdgpm3a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/x5d66axrflrhrgjvipf9l8i9imdgpm3a-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.linkwarden.serviceConfig':

       … while evaluating definitions from `/nix/store/25kbrlqwczmsmcijxm4wj4r3hf5ggrgr-source/nixos/modules/services/web-apps/linkwarden.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found a string with context: "/nix/store/0c4k03564qy4zjbh2ihjww79aypmba05-linkwarden-2.11.3/bin/linkwarden "                                                                                                                                                                                                                                                                                                                                                                                          
```
