From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 01:31:37 +0000
Message-ID: <265783.rc1390548398@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390535909@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390535909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390548398
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,343 @@
> [...]
> +      default = "*:0,15,30,45";
> +      description = lib.mdDoc "When to run the connector, OnCalendar syntax.";
> +    };
> +
> +    ldap = mkOption {
> +      description = lib.mdDoc "Options to configurate LDAP.";
> +      type = types.submodule {
> +        freeformType = semanticConfType;

testing it with this config

```
      ldap = {
        password = "not_password";
        not_password = {
          active = false;
          thing = 1234;
          password = "password";
        };
      };
```


``freeformType = pkgs.formats.json {};``  
``error: A definition for option `services.bitwarden_directory_connector.ldap._module.freeformType' is not of type `null or optionType'. Definition values:``


``freeformType = types.attrsOf (pkgs.formats.json {});``  
`` error: attribute 'check' missing``
