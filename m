From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Sun, 21 Apr 2024 14:04:07 +0000
Message-ID: <302269.rc1573763966@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1573763966
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm755 srm $out/bin
> +    install -Dm755 sfill $out/bin
> +    install -Dm755 sswap $out/bin
> +    install -Dm755 sdmem $out/bin
> +    install -Dm755 sfill.1 $out/share/man/man1/sfill.1.gz
> +    install -Dm755 srm.1 $out/share/man/man1/srm.1.gz
> +    install -Dm755 smem.1 $out/share/man/man1/smem.1.gz
> +    install -Dm755 sswap.1 $out/share/man/man1/sswap.1.gz

Right now this copies the binaries so that $out/bin is the executable directly, also these commands can be shorter and man pages should probably not have the x bit
```
$ results/thc-secure-delete/bin --help
results/thc-secure-delete/bin: illegal option -- -
smem v3.1 (c) 1997-2003 by van Hauser / THC <vh@thc.org>
```
```suggestion
    install -d $out/bin $out/share/man/man1
    install -m755 srm sfill sswap sdmem $out/bin
    
    for file in sfill.1 srm.1 smem.1 sswap.1; do
      install -m644 $file $out/share/man/man1/$file.gz
    done
```
