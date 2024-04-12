From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpoases: init at 3.2.1
Date: Fri, 12 Apr 2024 07:15:28 +0000
Message-ID: <298325.rc1562129447@nixpkgs.nixlore.dev>
In-Reply-To: <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
References: <298325@nixpkgs.nixlore.dev> <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298325#discussion_r1562129447
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "qpoases";
> +  version = "3.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "coin-or";
> +    repo = finalAttrs.pname;
> +    rev = "releases/${finalAttrs.version}";
> +    sha256 = "sha256-NWKwKYdXJD8lGorhTFWJmYeIhSCO00GHiYx+zHEJk0M=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
