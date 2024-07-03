From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Wed, 03 Jul 2024 19:18:24 +0000
Message-ID: <323056.c2207023270@nixpkgs.nixlore.dev>
In-Reply-To: <323056@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#issuecomment-2207023270
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smaller closure for jax:
```
❯ nom build --impure -f jax-image.nix -I nixpkgs=flake:github:NixOS/nixpkgs/master -o jax-pre.img
❯ readlink jax-pre.img | xargs du -hs
2.9G    /nix/store/7iamp7aa95q4ddnmkm99pzwik8dgy2i2-torch.tar.gz
❯ nom build --impure -I nixpkgs=flake:$PWD -f jax-image.nix -o jax-post.img
❯ readlink jax-post.img | xargs du -hs
2.3G    /nix/store/q2s38xfsn3wbnrl32x58my55j8xsgp6k-torch.tar.gz


❯ cat jax-image.nix 
with import <nixpkgs> { };

dockerTools.buildLayeredImage {
  name = "torch";
  contents = [
    (python3.withPackages (ps: [
      ps.jax
      ps.jaxlib
    ])) 
  ];
}
❯ cat ~/.config/nixpkgs/config.nix 
{
  cudaSupport = true;
  cudaCapabilities = [
    "7.0"
    "8.0"
    "8.6"
  ];
  cudaEnableForwardCompat = false;
  allowUnfreePredicate =
    p:
    builtins.all (
      license:
      license.free
      || builtins.elem license.shortName [
        "CUDA EULA"
        "cuDNN EULA"
        "NVidia OptiX EULA"
      ]
    ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]);
  permittedInsecurePackages = [
    "electron-24.8.6"
    "zotero-6.0.27"
  ];
}
```
