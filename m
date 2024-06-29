From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Sat, 29 Jun 2024 01:35:17 +0000
Message-ID: <323256.rc1659468092@nixpkgs.nixlore.dev>
In-Reply-To: <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1659468092
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -42,56 +44,69 @@ let
> [...]
> -  version = "0.14.17";
> +  version = "0.15.4";
>  
>    src = fetchurl {
> -    url = "https://github.com/sile-typesetter/sile/releases/download/v${finalAttrs.version}/sile-${finalAttrs.version}.tar.xz";
> -    sha256 = "sha256-f4m+3s7au1FoJQrZ3YDAntKJyOiMPQ11bS0dku4GXgQ=";
> +    url = "https://github.com/sile-typesetter/sile/releases/download/v${finalAttrs.version}/sile-${finalAttrs.version}.tar.zst";
> +    sha256 = "0n13kv1pabqccjycswcfafhks54l9ck6k8dfkd436jggharkgn1m";

generally SRI hash is preferred (you could get this hash from e.g., `nix-hash --to-sri --type sha256 0n13kv1pabqccjycswcfafhks54l9ck6k8dfkd436jggharkgn1m`)

`zstd` is moved in here to facilitate `fetchCargoTarball`

```suggestion
    hash = "sha256-Ndg3s4LvSTNIm66haSZLlBQ9oVOOcc28ZAwvdcOeI1g=";
    nativeBuildInputs = [ zstd ];
```
