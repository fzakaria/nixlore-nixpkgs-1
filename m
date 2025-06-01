From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 01 Jun 2025 17:25:57 +0000
Message-ID: <412668.rc2119361029@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2119361029
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,149 @@
> [...]
> +        HOST = "0.0.0.0";
> +        CONSOLE_JSON_STRING_LENGTH = 255;
> +      };
> +      default = { };
> +      description = "Environment variables that will be set for the service. See https://www.librechat.ai/docs/configuration/dotenv for a full list.";
> +    };
> +    settings = lib.mkOption {
> +      type = lib.types.attrs;

attrs is deprecated as it works poorly with options merging. Instead, [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) recommends using a submodule with its freeform type set to the type accepted by the config file format (in this case, YAML)


```suggestion
      type = lib.types.submodule {
        freeformType = format.type;

        # extra options to be used/verified by Nix - only add those that will be commonly set
        # options = { ... };
      };
```
