From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: init at 5.7.4
Date: Thu, 26 Sep 2024 14:30:45 +0000
Message-ID: <344667.rc1777192441@nixpkgs.nixlore.dev>
In-Reply-To: <344667.patch.b82dd5b61753@nixpkgs.nixlore.dev>
References: <344667@nixpkgs.nixlore.dev> <344667.patch.b82dd5b61753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344667#discussion_r1777192441
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pname = "amiberry";
> +  version = "5.7.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "BlitterStudio";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-EOoVJYefX2pQ2Zz9bLD1RS47u/+7ZWTMwZYha0juF64=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
