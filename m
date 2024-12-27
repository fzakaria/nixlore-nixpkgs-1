From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 01:06:19 +0000
Message-ID: <368187.c2563207788@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563207788
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> let
> ...
> in pkgs.mkShell {
>   buildInputs = with pkgs; [ octave octavePackages.ltfat ];
> }
> ```

1 thing to change here, which may fix things (but I seriously doubt). When you are adding packages to an environment for Octave, do not just specify them in the package list. Instead, you need to inform Nix about the Octave packages you want to use so Nix's Octave machinery can install the requested packages in the right spot. (See [Nixpkgs' documentation](https://nixos.org/manual/nixpkgs/stable/#ssec-octave-packaging)) So your line should be:

```nix
buildInputs = with pkgs; [ octave.withPackages(ps: with ps; [ ltfat ]) ]
```

That `LDFLAGS` seems suspect, yet. I will have to investigate some more.
