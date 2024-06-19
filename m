From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages_5.rocblas
Date: Wed, 19 Jun 2024 07:04:17 +0000
Message-ID: <302412.c2177904256@nixpkgs.nixlore.dev>
In-Reply-To: <302412@nixpkgs.nixlore.dev>
References: <302412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302412#issuecomment-2177904256
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice finding! I tried to pick it from `master`  and it works for me. Thank you.

Would be nice to backport it to  `nixos-24.05`.
*(making an override seems to be complicated as it is in `let .. in` section and it might be easier to override `.override` to do nothing)*

P.S. Next override to replicate that change works too:
```nix
  ollama = pkgs.ollama.override {
    rocmPackages = pkgs.rocmPackages // {
      # Ignore overrides for rocblas
      rocblas = pkgs.rocmPackages.rocblas // { override = (attrs: pkgs.rocmPackages.rocblas); };
    };
  };
```
