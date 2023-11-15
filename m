From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lngen: init at unstable-2023-10-17
Date: Wed, 15 Nov 2023 17:25:17 +0000
Message-ID: <267400.rc1394525855@nixpkgs.nixlore.dev>
In-Reply-To: <267400.patch.68ce3b5fffcc@nixpkgs.nixlore.dev>
References: <267400@nixpkgs.nixlore.dev> <267400.patch.68ce3b5fffcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267400#discussion_r1394525855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lngen/package.nix b/pkgs/by-name/ln/lngen/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +mkDerivation {
> +  pname = "lngen";
> +  version = "unstable-2023-10-17";
> +  src = fetchFromGitHub {
> +    owner = "plclub";
> +    repo = "lngen";
> +    rev = "c7645001404e0e2fec2c56f128e30079b5b3fac6";
> +    sha256 = "2vUYHtl9yAadwdTtsjTI0klP+nRSYGXVpaSwD9EBTTI=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
