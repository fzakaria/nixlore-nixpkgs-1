From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: enable whatsapp module
Date: Sat, 04 Jan 2025 18:38:27 +0000
Message-ID: <370927.rc1903137276@nixpkgs.nixlore.dev>
In-Reply-To: <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
References: <370927@nixpkgs.nixlore.dev> <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370927#discussion_r1903137276
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -24,16 +27,56 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  libcgowm = buildGoModule {
> +    pname = "nchat-wmchat-libcgowm";
> +    inherit version;
> +
> +    inherit src;
> +    sourceRoot = "source/lib/wmchat/go";

```suggestion
    sourceRoot = "${src.name}/lib/wmchat/go";
```
