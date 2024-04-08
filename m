From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i2p: cleanup and build jbigi from source
Date: Mon, 08 Apr 2024 14:21:39 +0000
Message-ID: <266109.rc1555929621@nixpkgs.nixlore.dev>
In-Reply-To: <266109.patch.a09ac6605320@nixpkgs.nixlore.dev>
References: <266109@nixpkgs.nixlore.dev> <266109.patch.a09ac6605320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266109#discussion_r1555929621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -1,60 +1,98 @@
> [...]
> +    mkdir -p $out/{bin,share,geoip}
> +    mv pkg-temp/* $out
> +    mv core/c/jbigi/*.so $out/lib
>      mv $out/man $out/share/
> -    chmod +x $out/bin/* $out/i2psvc
>      rm $out/{osid,postinstall.sh,INSTALL-headless.txt}
> +
> +    for jar in $(ls $out/lib/*.jar); do

```suggestion
    for jar in $out/lib/*.jar; do
```
