From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-satellite: fix override to use dependencies
Date: Mon, 02 Jun 2025 17:47:51 +0000
Message-ID: <411891.c2931780714@nixpkgs.nixlore.dev>
In-Reply-To: <411891@nixpkgs.nixlore.dev>
References: <411891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411891#issuecomment-2931780714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, since `dependencies` are just a passed into `propagatedBuildInputs`. There is no reason one would exist when the other does not. 

https://github.com/NixOS/nixpkgs/blob/3603bcb66c0a5d4529370510bd6529d34107d63a/pkgs/development/interpreters/python/mk-python-derivation.nix#L372-L381

And sure enough:

```
nix-repl> wyoming-satellite.dependencies
[
  «derivation /nix/store/6s50b8mm2ik1sh8z9chqhgrja1pc2nsx-python3.12-pyring-buffer-1.0.1.drv»
  «derivation /nix/store/w190945qx963z0z73i04ir5rlnn6h6cn-python3.12-wyoming-1.5.4.drv»
  «derivation /nix/store/kwakp56zxvswh6z2y7g0ildajg0sqw2d-python3.12-zeroconf-0.147.0.drv»
]

nix-repl> wyoming-satellite.propagatedBuildInputs
[
  «derivation /nix/store/6s50b8mm2ik1sh8z9chqhgrja1pc2nsx-python3.12-pyring-buffer-1.0.1.drv»
  «derivation /nix/store/w190945qx963z0z73i04ir5rlnn6h6cn-python3.12-wyoming-1.5.4.drv»
  «derivation /nix/store/kwakp56zxvswh6z2y7g0ildajg0sqw2d-python3.12-zeroconf-0.147.0.drv»
  «derivation /nix/store/z22g908n9sgcdsly56xyph8qybxcdrm9-python3-3.12.10.drv»
]
```

Can you post a more complete stack trace, that shows the error? I think part of the issue is that what was posted hid the actual error message.
