From: "stevenewey" <stevenewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus from unstable channel not starting
Date: Sat, 30 Mar 2024 09:44:44 +0000
Message-ID: <300081.c2027994298@nixpkgs.nixlore.dev>
In-Reply-To: <300081@nixpkgs.nixlore.dev>
References: <300081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300081#issuecomment-2027994298
X-GitHub-Login: stevenewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, specifically running Incus from unstable on a 23.11 stable system. There was a recent change in #294548 that moves the runtime dependencies from the package to the module.

I worked around it on my system using the module from unstable...

```nix
{
  # from my system's module in nixosConfiguration...

  disabledModules = [ "virtualisation/incus.nix" ]; 

  imports = [
      "${inputs.nixpkgs-unstable}/nixos/modules/virtualisation/incus.nix" 
  ];

  # client package now separated...
  virtualisation.incus.clientPackage = pkgs.unstable.incus.client; 

}
```

I also needed #300060 for my VMs, which hasn't merged into unstable yet, so temporarily I've changed the import above to...
```
      "${inputs.nixpkgs-master}/nixos/modules/virtualisation/incus.nix" 
```

Hope that helps!
