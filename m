From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Wed, 03 Jul 2024 15:31:03 +0000
Message-ID: <323056.c2206567488@nixpkgs.nixlore.dev>
In-Reply-To: <323056@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#issuecomment-2206567488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking some closure says before/after the PR:
```nix
with import <nixpkgs> { };

dockerTools.buildLayeredImage {
  name = "torch";
  contents = [
    (python3.withPackages (ps: [
      ps.torch
      ps.torchaudio
      ps.torchvision
    ]))
  ];
}
```
```
❯ nom build --impure -f torch-image.nix -o torch-pre.img
❯ readlink torch-pre.img | xargs du -hs
3.2G    /nix/store/jy09wcj71jh05jncv9z5vhlsc6qsf898-torch.tar.gz
❯ nom build --impure -I nixpkgs=flake:$PWD -f torch-image.nix -o torch-post.img
❯ readlink torch-post.img | xargs du -hs
3.2G    /nix/store/1h7pifhxq6yfir50kwm414j4v1xnlan4-torch.tar.gz
```
I think we're OK

EDIT: `--impure` here picks up my `~/.config/nixpkgs/config.nix` which sets `cudaSupport`
