From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dragmap: init at 1.3.0
Date: Wed, 01 May 2024 20:48:30 +0000
Message-ID: <307720.rc1586809386@nixpkgs.nixlore.dev>
In-Reply-To: <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev> <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720#discussion_r1586809386
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Illumina";
> +    repo = pname;
> +    rev = "${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-f1jsOErriS1I/iUS4CzJ3+Dz8SMUve/ccb3KaE+L7U8=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
