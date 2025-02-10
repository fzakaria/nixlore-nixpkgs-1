From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: fix compilation issue
Date: Mon, 10 Feb 2025 08:36:54 +0000
Message-ID: <380749.rc1948593814@nixpkgs.nixlore.dev>
In-Reply-To: <380749.patch.da0531911b69@nixpkgs.nixlore.dev>
References: <380749@nixpkgs.nixlore.dev> <380749.patch.da0531911b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380749#discussion_r1948593814
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -53,16 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        which the Illumina team created to procude the same results as their
>        proprietary DRAGEN hardware.
>      '';
> -    license = licenses.gpl3;
> -    platforms = platforms.unix;
> -    maintainers = with maintainers; [ apraga ];
> +    license = lib.licenses.gpl3;
> +    platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.unix;

```suggestion
    platforms = [ "x86_64-linux" ];
```
