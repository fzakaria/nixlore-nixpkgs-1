From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: 0.12.0 -> 0.13.0
Date: Thu, 23 May 2024 12:48:54 +0000
Message-ID: <313251.rc1611635528@nixpkgs.nixlore.dev>
In-Reply-To: <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
References: <313251@nixpkgs.nixlore.dev> <313251.patch.eff2e77eee92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313251#discussion_r1611635528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -25,18 +25,17 @@ stdenv.mkDerivation rec {
> [...]
> -  # filter out one test that fails in the sandbox of nix
> -  checkPhase = let
> -    exclude-tags = if stdenv.isDarwin then "nix,mac" else "nix";
> +  # filter out one test that fails in the sandbox of nix or with neovim v0.10
> +  # or on macOS
> +  preCheck = let
> +    exclude-tags = "nix,v10" + lib.strings.optionalString stdenv.isDarwin ",mac";
>    in ''

```suggestion
  preCheck = ''
```
