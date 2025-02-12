From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Wed, 12 Feb 2025 16:51:14 +0000
Message-ID: <379764.c2654304334@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-2654304334
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this:
```
nix.settings.system-features-attrset = {
    big-parallel = false;
    custom-feature1 = true;
};
```

So we could get the system-features with:
```
 builtins.attrNames (builtins.filterAttrs (name: value: value == true) config.nix.settings.system-features-attrset);
```
I believe we could modify this without distrupting much of anything inside nixpkgs because the `system-features` setting is only used inside `nixos/modules/config/nix.nix` and `nix-required-mounts` files.
