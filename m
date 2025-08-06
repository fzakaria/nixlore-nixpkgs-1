From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.19 -> 0.15.2
Date: Wed, 06 Aug 2025 22:39:26 +0000
Message-ID: <424156.rc2258457975@nixpkgs.nixlore.dev>
In-Reply-To: <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev> <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156#discussion_r2258457975
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -57,15 +65,32 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    inherit pname version src;
> +    inherit
> +      pname
> +      version
> +      src
> +      patches
> +      ;
>      fetcherVersion = 1;

Can you try updating to the latest [fetcherVersion](https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion)? You also need to regenerate the hash. It hopefully fixes the hash mismatch error that happened to a few people

```suggestion
    fetcherVersion = 2;
```
