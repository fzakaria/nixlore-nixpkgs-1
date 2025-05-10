From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: failed to create vulkan instance (Nvidia)(x86_64)
Date: Sat, 10 May 2025 06:26:55 +0000
Message-ID: <393003.c2868496157@nixpkgs.nixlore.dev>
In-Reply-To: <393003@nixpkgs.nixlore.dev>
References: <393003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393003#issuecomment-2868496157
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by adding this to my system config:
```nix
  hardware.graphics.extraPackages = with pkgs; [
    vulkan-loader
    vulkan-validation-layers
    vulkan-extension-layer
  ];

```
