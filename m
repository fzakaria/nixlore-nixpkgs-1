From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Sat, 20 Dec 2025 03:59:51 +0000
Message-ID: <379544.c3677346896@nixpkgs.nixlore.dev>
In-Reply-To: <379544@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#issuecomment-3677346896
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a Nvidia DGX Spark, I'm also getting a SIGSEGV with vulkaninfo, that being said GL seems to work perfectly fine.
In case anyone else wants to get GL working for Nvidia you can use the following config:
```nix
  virtualisation.fex = {
    enable = true;
    guestPackageSets = [
       (import pkgs.path { system = "x86_64-linux"; config.allowUnfree = true; })
    ];
    extraPackages = guestPkgs: [ guestPkgs.linuxPackages_latest.nvidiaPackages.beta guestPkgs.stdenv.cc.cc  ];
    addToNixSandbox = true;
  };
  ```
  
if you don't have an x86_64 builder lying (or running) around you'll need to enable fex, and `addToNixSandbox`, rebuild, then add the rest of the configuration, does take quite awhile to get all the nvidia bits compiled though

(Noting only OpenGL works, EGL fails)
