From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Sat, 07 Sep 2024 01:21:40 +0000
Message-ID: <338267.rc1747853562@nixpkgs.nixlore.dev>
In-Reply-To: <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1747853562
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -372,7 +444,56 @@ let
> [...]
> +        ))
> +        (lib.remove null)
> +      ]
> +
> +      # Check that some problem kinds are unqiue
> +      ++ lib.pipe meta.problems [
> +        (lib.mapAttrs (name: problem: { kind = name; } // problem))
> +        # Count the number of instances of each problem kind,

I think the manual counting & checking is better implemented by combining `groupBy` & `concatMap` over `problemKindsUnique'`.
