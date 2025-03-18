From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Cut off virtualisation.vmVariant.virtualisation.vmVariant
Date: Tue, 18 Mar 2025 19:12:45 +0000
Message-ID: <390717.r2695634670@nixpkgs.nixlore.dev>
In-Reply-To: <390717@nixpkgs.nixlore.dev>
References: <390717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390717#pullrequestreview-2695634670
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

The following tests were successful to my expectation:

```
nix-build $(nix-instantiate --expr 'let inherit ((import ./nixos {
  configuration = { modulesPath, ... }: {
    imports = [ "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix" ];
    config = {
      virtualisation.vmVariant.networking.hostName = "vm";
    };
  };
}).config.system.build) toplevel vm vmWithBootLoader; in [ toplevel vm vmWithBootLoader ]')
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/sfr7grrdh5v4y978q492qvphvgd828d4-nixos-system-nixos-25.05pre-git
/nix/store/ihxssrwczgqnrr2x69illciai2d3j8ws-nixos-vm
/nix/store/zps0bk3wk24nx474ddm8sfw8cqp4ax99-nixos-vm
```

```
nix-instantiate --eval --strict --expr 'let inherit (import ./nixos {
  configuration = { modulesPath, ... }: {
    config = {
      virtualisation.vmVariant.networking.hostName = "vm";
    };
  };
}) config; in [ config.networking.hostName config.virtualisation.vmVariant.networking.hostName ]'
[ "nixos" "vm" ]
```

```
nix-instantiate --eval --strict --expr 'let inherit (import ./nixos {
  configuration = { modulesPath, ... }: {
    config = {
      virtualisation.vmVariant.networking.hostName = "vm";
    };
  };
}) config; in config.virtualisation.vmVariant.virtualisation.vmVariant'
error: virtualisation.vmVariant*.virtualisation.vmVariant is not supported
```

PS. I rebased onto master before testing.

Reviewed-by: aforemny <aforemny@users.noreply.github.com>
