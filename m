From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Fri, 01 Dec 2023 12:53:05 +0000
Message-ID: <271271.rc1412069367@nixpkgs.nixlore.dev>
In-Reply-To: <271271.patch.8b5666c133a5@nixpkgs.nixlore.dev>
References: <271271@nixpkgs.nixlore.dev> <271271.patch.8b5666c133a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271271#discussion_r1412069367
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "openwall";
> +    repo = "passwdqc";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-EgPeccqS+DDDMBVMc4bd70EMnXFuyglftxuqoaYHwNY=";
> +  };
> +

```suggestion
  patches = [
    # Fix macOS and Solaris builds
    (fetchpatch {
      url = "https://github.com/openwall/passwdqc/commit/fbf38229857f3d1982aa305c20da5e1ea0195b3e.patch";
      hash = "sha256-FaEWROHwFzd4ZTeKyPvuAr9vcgnHEv8MhERblIU8JC4=";
    })
  ];
```
