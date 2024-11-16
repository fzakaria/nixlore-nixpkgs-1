From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Sat, 16 Nov 2024 01:06:01 +0000
Message-ID: <355785.rc1844739272@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1844729507@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1844729507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844739272
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +        settings = mkOption {
> +          type = configFormat.type;
> +          description = ''
> +            Configuration for Porn-Vault. The attributes are serialized to JSON in config.json.
> +
> +            See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json
> +          '';
> +          default = import ./default-config.nix;

You said [above](https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842494492) that porn-vault wouldn't start without all of the keys in the configuration present. Currently, it's possible to configure this module like this

```nix
{
  services.porn-vault.config = lib.mkForce {
    myConfigOption = "value";
  };
}
```

and that will result in *only* the `myConfigOption` key being present in the final file -- which would cause the service to fail. This `apply` line prevents cases like this by basically always merging what the user sets (only `myConfigOption` in this case) and the default config we provide, so that all required keys are always present
