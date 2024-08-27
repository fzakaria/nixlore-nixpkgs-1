From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: add support for patches
Date: Tue, 27 Aug 2024 01:14:02 +0000
Message-ID: <337538.rc1731995429@nixpkgs.nixlore.dev>
In-Reply-To: <337538.patch.0afcab8eef47@nixpkgs.nixlore.dev>
References: <337538@nixpkgs.nixlore.dev> <337538.patch.0afcab8eef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337538#discussion_r1731995429
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -41,12 +44,33 @@ let
> [...]
>        } // lib.optionalAttrs (type != null) { inherit type value; };
>  
> -  # shadows args.lockFileContents
> -  lockFileContents =
> -    if lockFile != null
> -    then builtins.readFile lockFile
> +  lockFileContents' =
> +    if args.lockFile != null

```suggestion
    if (args.lockFile or null) != null
```
