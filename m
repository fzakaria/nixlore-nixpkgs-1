From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 28 Jun 2024 19:35:22 +0000
Message-ID: <313671.rc1659235712@nixpkgs.nixlore.dev>
In-Reply-To: <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1659235712
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +          ---
> +          ${builtins.readFile (yaml.generate "suricata-settings-raw.yaml" (lib.filterAttrsRecursive (name: value: value != null) cfg.settings))}
> +        '';
> +      };
> +      description = ''
> +        The suricata configuration file, usually you don't want to override the default value
> +        and just use the settings options. If you want to include extra configuration to the file
> +        use the include option.

```suggestion
        Configuration file for suricata.
        
        It is not usual to override the default values; it is recommended to use `settings`. 
        If you want to include extra configuration to the file, use the `includes`.
```

Unfortunately I do not remember the rules for formatting and link referencing inside NixOS modules.
