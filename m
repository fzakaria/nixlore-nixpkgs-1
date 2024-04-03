From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.19.0 -> 3.19.4
Date: Wed, 03 Apr 2024 16:11:43 +0000
Message-ID: <295730.c2035025413@nixpkgs.nixlore.dev>
In-Reply-To: <295730@nixpkgs.nixlore.dev>
References: <295730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295730#issuecomment-2035025413
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posterity note (and maybe something to aid newbies like me). Since this PR has just been sitting for a while, I was able to grab this bumped version by adding in an overlay in my nixos config:
```nix
{
  # ...
  nixpkgs.overlays = [
    (self: super: {
      flutter = (import (builtins.fetchTarball {
        url = "https://github.com/ethnh/nixpkgs/archive/ad91edc21794a630d72615799a0d51cae868e898.tar.gz";
      }) {}).flutter;
    })
  ];
}
```
