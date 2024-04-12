From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpoases: init at 3.2.1
Date: Fri, 12 Apr 2024 07:15:48 +0000
Message-ID: <298325.rc1562130434@nixpkgs.nixlore.dev>
In-Reply-To: <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
References: <298325@nixpkgs.nixlore.dev> <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298325#discussion_r1562130434
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "sha256-NWKwKYdXJD8lGorhTFWJmYeIhSCO00GHiYx+zHEJk0M=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "shared-libs.patch";
> +      url = "https://github.com/coin-or/qpOASES/pull/109/commits/cb49b52c17e0b638c88ff92f4c59e347cd82a332.patch";
> +      sha256 = "sha256-6IoJHCFVCZpf3+Im1f64VwV5vj+bbbwCSF0vqpdd5Os=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
