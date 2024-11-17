From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some haskellPackages on x86_64-darwin have a broken package db due to store corruption on a Hydra builder
Date: Sun, 17 Nov 2024 16:23:36 +0000
Message-ID: <356741.c2481351605@nixpkgs.nixlore.dev>
In-Reply-To: <356741@nixpkgs.nixlore.dev>
References: <356741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356741#issuecomment-2481351605
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Notice the hash difference
> 
> What hash do you mean? Note that Haskell packages are not bit for bit reproducible, so output hashes are not worth comparing.

Between the hydra cache and the locally build package. Also, `nix-build -A haskellPackages.filepath-bytestring --system "x86_64-darwin" --check` will fail with `error: derivation '/nix/store/m1vhbnxqpapssfivncxl8fs0qz2qb52y-filepath-bytestring-1.4.100.3.2.drv' may not be deterministic: output '/nix/store/2l34mrv2p55rgh2x42m7vr4s65mnl1wd-filepath-bytestring-1.4.100.3.2' differs`
