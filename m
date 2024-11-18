From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some haskellPackages on x86_64-darwin have a broken package db due to store corruption on a Hydra builder
Date: Mon, 18 Nov 2024 09:10:34 +0000
Message-ID: <356741.c2482358869@nixpkgs.nixlore.dev>
In-Reply-To: <356741@nixpkgs.nixlore.dev>
References: <356741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356741#issuecomment-2482358869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Between the hydra cache and the locally build package. Also, `nix-build -A haskellPackages.filepath-bytestring --system "x86_64-darwin" --check` will fail with `error: derivation '/nix/store/m1vhbnxqpapssfivncxl8fs0qz2qb52y-filepath-bytestring-1.4.100.3.2.drv' may not be deterministic: output '/nix/store/2l34mrv2p55rgh2x42m7vr4s65mnl1wd-filepath-bytestring-1.4.100.3.2' differs`

In and off itself this error is not significant since GHC produces nondeterministic outputs (this will hopefully change soon). The file missing is significant, of course.
