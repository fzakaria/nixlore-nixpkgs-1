From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init: include the general system's software and wrappers in PATH
Date: Tue, 17 Sep 2024 20:09:53 +0000
Message-ID: <342584.rc1763924512@nixpkgs.nixlore.dev>
In-Reply-To: <342584.patch.76b614be3994@nixpkgs.nixlore.dev>
References: <342584@nixpkgs.nixlore.dev> <342584.patch.76b614be3994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342584#discussion_r1763924512
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -75,6 +75,11 @@ in {
>        after = [ "multi-user.target" ];
>        requires = [ "network-online.target" ];
>  
> +      path = [
> +        "/run/wrappers"
> +        "/run/current-system/sw"

Note:

```
      path = mkOption {
        default = [];
        type = with types; listOf (oneOf [ package str ]);
        description = ''
          Packages added to the service's {env}`PATH`
          environment variable.  Both the {file}`bin`
          and {file}`sbin` subdirectories of each
          package are added.
        '';
      };
```

suggests `/bin` should not be necessary
