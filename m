From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Thu, 27 Jun 2024 11:45:40 +0000
Message-ID: <322388.rc1656985875@nixpkgs.nixlore.dev>
In-Reply-To: <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1656985875
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1083,26 +1159,27 @@ in
> [...]
> -                  });
> -                };
> -              });
> -              inherit (old.llvmPackages) libraries release_version;
> -            in
> -            { inherit tools libraries release_version; } // tools // libraries;
> +        # binutils-unwrapped needs to build the LLVM man pages, which requires a lot of Python stuff
> +        # that ultimiately ends up depending on git. Fortunately, the git dependency is only for check

```suggestion
        # that ultimately ends up depending on git. Fortunately, the git dependency is only for check
```
