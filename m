From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 05:45:46 +0000
Message-ID: <353651.rc1884823824@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1884823824
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,280 @@
> [...]
> +          Leave one of the two options unset or explicitly set them to `null`.
> +        '';
> +      }
> +    ];
> +
> +    # DynamicUser requires both user and group to exist or both not to exist.
> +    # If we're configured to run under a different user or group, ensure
> +    # the other default exists.

This would be much better placed in assertion, as this requirement is easily broken with the following

```nix
import ./nixos {
  configuration = {
    services.conduwuit = {
      enable = true;

      user = "testUser";
    };
  };
}
```

```
nix-repl> conduwuitUser = config.services.conduwuit.user

nix-repl> conduwuitGroup = config.services.conduwuit.group

nix-repl> config.users.users.${conduwuitUser}
error: attribute 'testUser' missing
       at «string»:1:1:
            1| config.users.users.${conduwuitUser}
             | ^

nix-repl> config.users.groups.${conduwuitGroup}
evaluation warning: system.stateVersion is not set, defaulting to 25.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
{
  gid = null;
  members = [ ... ];
  name = "conduwuit";
}
```
