From: "c4lliope" <c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir / erlang OTP : enable `wxWebView`
Date: Thu, 16 Nov 2023 06:29:48 +0000
Message-ID: <267712.c1813862491@nixpkgs.nixlore.dev>
In-Reply-To: <267712@nixpkgs.nixlore.dev>
References: <267712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267712#issuecomment-1813862491
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada -
Using your guidance and some help from another member of hacdc.org,
I had some luck making a flake!

```nix
{
  inputs = { nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable"; };
  outputs = { nixpkgs, ... }: 
  let
    arch = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${arch};
  in 
  with pkgs;
  {
    packages.x86_64-linux = rec {
      wx = (wxGTK32.override { withWebKit = true; });
      erl = erlang_26.override { wxPackages = [ libGL libGLU wx xorg.libX11 ]; };
      ex = (beam.packagesWith erl).elixir_1_15;
    };
  };
}
```

```console
calliope@chesapeake:~/wx/ > ./result/bin/iex -e ':wx.demo'
```

![Screenshot from 2023-11-16 01-28-30](https://github.com/NixOS/nixpkgs/assets/30454698/db223fef-d30a-4522-9009-9e608b340584)
