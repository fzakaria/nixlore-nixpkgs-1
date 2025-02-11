From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Tue, 11 Feb 2025 20:36:03 +0000
Message-ID: <381224.c2652011698@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2652011698
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @malte-v I think it has to do with IFD (Import From Derivation):
> 
> the way `vmTools.makeImageFromDebDist` is implemented, it generates a `.nix` file (see [here](https://github.com/NixOS/nixpkgs/blob/5f1bc2af4c1bf189b2c8f2356d4e757c6aa1aaf7/pkgs/build-support/vm/default.nix#L746-L748)) and then imports it ([here](https://github.com/NixOS/nixpkgs/blob/e4059bc756097d819856ddb0f357cce16affac11/pkgs/build-support/vm/default.nix#L771)). This behavior is not allowed in nixpkgs, so I think `vmTools` as a whole is only usable outside of nixpkgs, unfortunately…

Thanks, that was it! I've checked in the generated nix file to get rid of the IFD and expanded the instructions for updating accordingly.
