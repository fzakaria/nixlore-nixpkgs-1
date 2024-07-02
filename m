From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Tue, 02 Jul 2024 21:16:09 +0000
Message-ID: <319146.rc1663180255@nixpkgs.nixlore.dev>
In-Reply-To: <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1663180255
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      sha256 = "sha256-76ib8KMjTS2iUOwkQYCsoeL3GwBaA/MRQU2eGjJEpOo=";
> +    };
> +  };
> +in
> +buildGoModule (let
> +  testFarm = linkFarm "dep-tree_testDeps-farm"
> +    (builtins.attrValues
> +      (builtins.mapAttrs (name: value: { name = name; path = value; }) testDeps));

This is a bit of unnecessary eval work. `linkFarm` happens to prefer attrsets, but can take lists and convert them back to attrsets:

https://github.com/NixOS/nixpkgs/blob/db4e8b299eb00afa2ed398f90a9a317431bf1af1/pkgs/build-support/trivial-builders/default.nix#L522-L528

To avoid converting back and forth, we should just give it the attrset.

```suggestion
  testFarm = linkFarm "dep-tree_testDeps-farm" testDeps;
```
