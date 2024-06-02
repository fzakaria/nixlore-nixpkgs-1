From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 14:10:00 +0000
Message-ID: <316626.rc1623433250@nixpkgs.nixlore.dev>
In-Reply-To: <316626.rc1623361971@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev> <316626.rc1623361971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#discussion_r1623433250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/interoperability/cycloneds.md b/doc/interoperability/cycloneds.md
> @@ -0,0 +1,77 @@
> [...]
> +| `nix:fod:name`   | Derivation name, present when method is `"fetchzip"` |
> +| `nix:fod:ref`    | Git ref, present when method is `"fetchgit"` |
> +| `nix:fod:rev`    | Git rev, present when method is `"fetchgit"` |
> +| `nix:fod:sha256` | FOD hash |
> +| `nix:fod:url`    | URL to fetch |
> +
> +
> +`nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following:

I have code for this out-of-tree, which is based on what I did for `buildNimPackage` for [reading lockfiles](https://github.com/NixOS/nixpkgs/blob/0e9703512aaa0dfa34f15e4931a2f7d58a47bcb1/pkgs/development/compilers/nim/build-nim-package.nix#L42). I was using the methods `fetchzip` and `git` but I like `fetchgit` for consistency.
