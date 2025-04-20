From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualization: add boolean option isVmVariant
Date: Sun, 20 Apr 2025 00:00:19 +0000
Message-ID: <399883.rc2051602917@nixpkgs.nixlore.dev>
In-Reply-To: <399883.rc2051464160@nixpkgs.nixlore.dev>
References: <399883@nixpkgs.nixlore.dev> <399883.rc2051464160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399883#discussion_r2051602917
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix

I'm not entirely convinced `isVmVariant` is worth introducing more `specialArgs`, it would also open the door for a `currentSpecialization` str to get added as well. There is also like you mention the fact that documenting the feature in a way that is discoverable for users becomes a lot harder.

I've used the proposed option to condition whole files like so:

```nix
{ config, pkgs, lib, ... }:

lib.mkIf (!config.virtualisation.isVmVariant)

{
  ...
}
```

or 

```nix
{ config, pkgs, lib, ... }:

{
  config = lib.mkIf (!config.virtualisation.isVmVariant) {
    ...
  };
}
```

this is a higher eval cost compared to a the `specialArgs` approach, but the ergonomics are just fine.
