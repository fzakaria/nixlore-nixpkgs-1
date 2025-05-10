From: "MESHtro" <MESHtro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Sat, 10 May 2025 16:29:57 +0000
Message-ID: <393003.c2869004845@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-2869004845
X-GitHub-Login: MESHtro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got it working. 
I tried setting:
`  hardware.graphics.extraPackages = with pkgs; [
    vulkan-loader
    vulkan-validation-layers
    vulkan-extension-layer
  ];`
at first, but it did not help. Running out of idsea I tried installing Steam via programs.steam because I had it installed via home.packages in home-manager and Steam suddenly started working and one game I currently had installed (Ghostwire: Tokyo) launched as well.

I have `home-manager.useGlobalPkgs = true;` in my flake so I thought there should be no difference in the way I install the package.
