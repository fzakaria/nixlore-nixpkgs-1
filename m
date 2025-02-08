From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 14:37:56 +0000
Message-ID: <380046.rc1947836922@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947836922
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> [...]
> +        Configuration for Routinator 3000, see <https://routinator.docs.nlnetlabs.nl/en/stable/manual-page.html#configuration-file> for options
> +      '';
> +      default = {
> +        repository-dir = "/var/lib/routinator/rpki-cache";
> +        rtr-listen = [ "127.0.0.1:3323" ];
> +        http-listen = [ "127.0.0.1:8323" ];
> +      };
> +    };

If you want people to be able to rely on the given defaults they cannot be a defaulted attribute set. This is because options use `mkOptionDefault`, but when a user configures the option they use a higher priority by default, thereby overwriting the complete attribute set.

By using a `submodule` with a `freeformType` you can expose each individual default as a separate option with typing, examples and a separate description. The `freeformType` also allows users to set arbitrary additional values, that we don't need to expose.
```suggestion
    settings = mkOption {
      type = types.submodule {
      	freeformType = settingsFormat.type;
      	options = {
          repository-dir = mkOption {
            type = types.path;
            default = "/var/lib/routinator/rpki-cache";
          };
          rtr-listen = mkOption {
            type = types.attrsOf types.str;
            default = [ "127.0.0.1:3323" ];
          };
          http-listen = mkOption {
            type = types.attrsOf types.str;
            default = [ "127.0.0.1:8323" ];
          };
      	};
      };
      description = ''
        Configuration for Routinator 3000, see <https://routinator.docs.nlnetlabs.nl/en/stable/manual-page.html#configuration-file> for options
      '';
      default = { };
    };
```
