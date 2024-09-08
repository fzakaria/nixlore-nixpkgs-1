From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add serviceDefaults
Date: Sun, 08 Sep 2024 14:09:18 +0000
Message-ID: <340197.c2336700988@nixpkgs.nixlore.dev>
In-Reply-To: <340197@nixpkgs.nixlore.dev>
References: <340197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197#issuecomment-2336700988
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this can be achieved without this PR using

```nix
{ lib, ... }: {
  security.pam.services = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule ({ config, ... }: {

      # Disable unix auth by default if p11Auth is enabled
      config.unixAuth = lib.mkIf config.p11Auth (lib.mkDefault false);
    
    }));
  };
}
```

Can you confirm that this would work for you? Note that there could still be a reason to have the option from this PR regardless: To make it easier to discover, because the above is a bit obscure. However, if the above works, you can definitely use the same approach in the implementation.

There's also efforts like @rhendric's https://github.com/NixOS/nixpkgs/pull/314058 to make this pattern easier, or the alternative of improving documentation and discoverability for the above pattern, which I'd weakly prefer to this PR though.
