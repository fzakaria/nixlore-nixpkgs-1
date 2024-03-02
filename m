From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.spacy: 3.7.3 -> 3.7.4
Date: Sat, 02 Mar 2024 22:41:04 +0000
Message-ID: <289693.c1974928921@nixpkgs.nixlore.dev>
In-Reply-To: <289693@nixpkgs.nixlore.dev>
References: <289693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289693#issuecomment-1974928921
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm `textnets` is building on darwin on `master`... This PR seems to break it though...

It appears to be that `torch` isn't building and it's a dependency. See the [ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.291938&attempt_id=45c5ea85-3141-4688-9edb-156de3f98bc9) log from `textnets` yesterday. The rest of the `textnets` build log looks fine. 

The `torch` build is timing out during some file generation:

```console
error: building of '/nix/store/919rz4h83yiickp8krbh03crpijgy3sz-python3.11-torch-2.2.1.drv^dev' from .drv file timed out after 3600 seconds
error: 1 dependencies of derivation '/nix/store/v0kw15mlilx74wl434zs324wd3niygc0-python3.11-wandb-0.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mdnwc3sdmvawsvxbr03744k613b7hmk5-python3.11-spacy-loggers-1.0.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n0y2wh2kgijrv3s6r4fywl18hynx5769-python3.11-spacy-3.7.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kwldvyc2yij40iwmjhnd4n4z0zh42zjd-python3.11-en_core_web_sm-3.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c1g3ysfr9dz9z564frd4gz4has0p3hyq-python3.11-spacy-lookups-data-1.0.5.drv' failed to build
error: 3 dependencies of derivation '/nix/store/hdhahcba2rad2f0q2dhjhk58apkk5z0w-python3.11-textnets-0.9.4.drv' failed to build
```

May be a load-related issue (or slow cross-compilation) in the Darwin build machine.
