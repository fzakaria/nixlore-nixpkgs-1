From: "kaneplusplus" <kaneplusplus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault when loading a package in R on Mac M1
Date: Fri, 08 Mar 2024 18:54:05 +0000
Message-ID: <293777.c1986236508@nixpkgs.nixlore.dev>
In-Reply-To: <293777@nixpkgs.nixlore.dev>
References: <293777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293777#issuecomment-1986236508
X-GitHub-Login: kaneplusplus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I figured it out.

If I start a nix-shell and check `.libPaths()` (where R looks for packages). I get the following:

```
> nix-shell -p R rPackages.ggplot2

[nix-shell:~/projects/telperian/build-and-deploy/build-packages/MCRC/inst/sim-real]$ R
...
> head(.libPaths())
[1] "/Users/mike/Library/R/arm64/4.3/library"
[2] "/nix/store/1pabv9bhqx6fsvc4lzs1darqrs1gnjvc-r-ggplot2-3.4.4/library"
[3] "/nix/store/3mcgh9kp5jfwi4ikq7c6g63imilajcfq-r-cli-3.6.2/library"
[4] "/nix/store/1722gizcnb92k3akvnkpn8mj9xd63asl-r-glue-1.6.2/library"
[5] "/nix/store/9axazs50jwrqcfdhpya0v96kcv53vkac-r-gtable-0.3.4/library"
```

For some reason the first place R looks for R packages on my machine is where my mac arm64 packages are. R tries to load the package and crashes.

A fix is to get rid of the first entry in `.libPaths()` with:

```
> .libPaths(.libPaths()[-1])
> head(.libPaths())
[1] "/nix/store/1pabv9bhqx6fsvc4lzs1darqrs1gnjvc-r-ggplot2-3.4.4/library"
[2] "/nix/store/3mcgh9kp5jfwi4ikq7c6g63imilajcfq-r-cli-3.6.2/library"
[3] "/nix/store/1722gizcnb92k3akvnkpn8mj9xd63asl-r-glue-1.6.2/library"
...
```

Now I can load packages.
