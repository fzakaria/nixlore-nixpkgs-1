From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: remove unsupported x86_64-darwin
Date: Sun, 19 May 2024 20:54:20 +0000
Message-ID: <312936.rc1606100961@nixpkgs.nixlore.dev>
In-Reply-To: <312936.patch.62a02b41d455@nixpkgs.nixlore.dev>
References: <312936@nixpkgs.nixlore.dev> <312936.patch.62a02b41d455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312936#discussion_r1606100961
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -114,6 +114,6 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>      changelog = "https://github.com/neovide/neovide/releases/tag/${version}";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ ck3d ];
> -    platforms = platforms.all;
> +    platforms = platforms.linux ++ [ "aarch64-darwin" ];

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin && stdenv.isx86_64;
```

If upstream supports x86_64-darwin.
