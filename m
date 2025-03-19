From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions.nix_2_26: cross-compiled nix fails to evaluate
Date: Wed, 19 Mar 2025 00:55:39 +0000
Message-ID: <381952.c2735041184@nixpkgs.nixlore.dev>
In-Reply-To: <381952@nixpkgs.nixlore.dev>
References: <381952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381952#issuecomment-2735041184
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I tracked down the issue..this works in `nixos/nix` because `nixComponents` is a top-level attribute in the package-set, as defined by the overlay (https://github.com/nixos/nix/blob/f497711aa8b0deef6639a6b980a43ee6b7fff149/flake.nix#L146), however in nixpkgs this is not the case, so `nixComponents` is never available in the package-set within nixpkgs. Whichever name is defined [here](https://github.com/nixos/nixpkgs/blob/7296c7ff9a434792907cfcd30b3d48ea5744029f/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix#L27) must be available under `pkgs` for cross to work.
