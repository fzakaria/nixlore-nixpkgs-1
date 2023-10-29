From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sun, 29 Oct 2023 07:23:46 +0000
Message-ID: <264023.rc1375382837@nixpkgs.nixlore.dev>
In-Reply-To: <264023.patch.211bc94a8909@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev> <264023.patch.211bc94a8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023#discussion_r1375382837
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -1,48 +1,51 @@
> [...]
>  
>    # Requires CPython
>    disabled = isPyPy;
>  
> +  # tests fail with linker errors on darwin
> +  broken = stdenv.isDarwin;
> +
>    meta = with lib; {

```suggestion
  meta = with lib; {
    # tests fail with linker errors on darwin
    broken = stdenv.isDarwin;
```
Besides this, LGTM
