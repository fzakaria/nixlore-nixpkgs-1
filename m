From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: update module after 1.0.1 changes
Date: Mon, 11 Mar 2024 12:53:12 +0000
Message-ID: <274307.rc1519667343@nixpkgs.nixlore.dev>
In-Reply-To: <274307.patch.36f1c0c2b3ab@nixpkgs.nixlore.dev>
References: <274307@nixpkgs.nixlore.dev> <274307.patch.36f1c0c2b3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274307#discussion_r1519667343
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -4,49 +4,33 @@ let
> [...]
> +    '')
> +    # removed option 'services.esdm.procEnable'
> +    (lib.mkRemovedOptionModule [ "services" "esdm" "procEnable" ] ''
> +      This option was replaced by 'esdm.linuxCompatServices' which defaults to true.
> +    '')
> +    # removed option 'services.esdm.verbose'
> +    (lib.mkRemovedOptionModule [ "services" "esdm" "verbose" ] ''
> +      This option was removed.

```suggestion
      There is no replacement.
```

The module already provides a message about the option being removed, see https://github.com/NixOS/nixpkgs/blob/8fac131a7316fbe3a7ef00dc7793a584995c9ec6/lib/modules.nix#L1101
