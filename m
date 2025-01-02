From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Thu, 02 Jan 2025 20:50:47 +0000
Message-ID: <370363.c2568361611@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2568361611
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried with fetchpatch2 first but got wrong output

```
ls $(nix-build applypatches.nix --no-out-link)/pkgs/by-name/dp/dprint/plugins

# wrong output compared to the git apply one above
```

```
{
  nixpkgs ? fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz",
  pkgs ? import nixpkgs { },
}:
pkgs.applyPatches {
  src = nixpkgs;
  name = "nixpkgs-patched";
  patches =
    builtins.map pkgs.fetchpatch2 [
      {
        url = "https://github.com/NixOS/nixpkgs/pull/369415.diff?full_index=1";
        hash = "sha256-KN1megdQEm1R1L+0GfZF1hj+8UMm0gsnEtplDGIMvHY=";
      }
      {
        url = "https://github.com/NixOS/nixpkgs/pull/370188.diff?full_index=1";
        hash = "sha256-++5G/uuadsdTelaB/D5oVmN4J4dr/7CVOG6YF0L3Wac=";
      }
      {
        url = "https://github.com/kachick/nixpkgs/pull/3.diff?full_index=1";
        hash = "sha256-QIpzjnsr8d+cXwjdXgehxg2FFai3MTt55yA/ZUMGSfQ=";
      }
    ];
}
```
