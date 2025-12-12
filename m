From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Fri, 12 Dec 2025 15:21:36 +0000
Message-ID: <398456.c3646975971@nixpkgs.nixlore.dev>
In-Reply-To: <398456@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#issuecomment-3646975971
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did bump into this problem because I wanted to use a fresher version of nixpkgs with the nixos-raspberrypi flake.

I wonder if the uncertainty is just around the key generation, maybe it is an option to have the generation of the key in a small utility function, then if I want to disable a module from `mkRemovedOptionModule` I could use this utility function to get the correct key.

It could then look somewhat like the following snippet I think:

```nix
  disabledModules = [
    # the module has been remove in nixpkgs, but that shouldn't prevent us
    # from using the now free (!) name for our module
    # mkRemovedOptionModule in `"modulesPath + rename.nix"`, unfortunately,
    # prevents us from doing so in upstream nixpkgs
    { key = mkRemovedOptionModuleKey [ "boot" "loader" "raspberryPi" ]; }
  ];
```

This could allow to have a solution available and still be able to replace the way how the key is generated if ever needed / wanted.
