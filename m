From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.17.4 -> 0.19.1; migrate to pkgs/by-name
Date: Sun, 16 Feb 2025 14:15:03 +0000
Message-ID: <380841.rc1957336792@nixpkgs.nixlore.dev>
In-Reply-To: <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
References: <380841@nixpkgs.nixlore.dev> <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380841#discussion_r1957336792
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -38,10 +38,10 @@ let
> [...]
> -    hash = "sha256-DAFKmr57fW2CWiexbP4Mvoqfh9ALpYEZv3NFK4Z4Zo4=";
> +  shards_0_19 = generic {
> +    version = "0.19.1";
> +    hash = "sha256-LOdI389nVsFXkKPKco1C+O710kBlWImzCvdBBYEsWQQ=";
>    };
>  
> -  shards = shards_0_17;
> +  shards = shards_0_19;

```suggestion
  shards = generic {
    version = "0.19.1";
    hash = "sha256-LOdI389nVsFXkKPKco1C+O710kBlWImzCvdBBYEsWQQ=";
  };
```
I think we should eliminate `shards_0_19` and only define `shards` for the following reasons:

- [No one](https://grep.app/search?q=shards_0_17) was using `shards_0_17` on GitHub
- The versioned shards [doesn't show up](https://search.nixos.org/packages?channel=unstable&query=shards) in search results
- Having one version of shards fixes the auto-update bot
- Nix already makes it easy for users to use any shards version
