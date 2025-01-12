From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 12 Jan 2025 11:38:18 +0000
Message-ID: <359984.rc1912430215@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1912430215
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +393,100 @@ in
> [...]
> +      inherit (pkgs) callPackage;
> +      directory = ./my-packages;
> +
> +      recurseIntoDirectory = processDir: args: let
> +        result = processDir args;
> +      in result // {
> +        recurseForDerivations = with lib;
> +          any (child: isDerivation child || child.recurseForDerivations or false) result;

```suggestion
        recurseForDerivations = lib.any (child: lib.isDerivation child || child.recurseForDerivations or false) result;
```

With statements are bad we shouldn't encurage their usage as people tend to copy examples.
