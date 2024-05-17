From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] challenger: init at 0.10.0
Date: Fri, 17 May 2024 22:57:07 +0000
Message-ID: <312528.rc1605602366@nixpkgs.nixlore.dev>
In-Reply-To: <312528.patch.a5d889421111@nixpkgs.nixlore.dev>
References: <312528@nixpkgs.nixlore.dev> <312528.patch.a5d889421111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312528#discussion_r1605602366
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/challenger/package.nix b/pkgs/by-name/ch/challenger/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    rm -f Makefile.am
> +    find wallet-core/challenger/ -type f -printf '  %p \\\n' | sort > Makefile.am.ext
> +    # Remove extra '\' at the end of the file
> +    truncate -s -2 Makefile.am.ext
> +    cat Makefile.am.in Makefile.am.ext >> Makefile.am
> +    # Prevent accidental editing of the generated Makefile.am
> +    chmod -w Makefile.am
> +    cd ..

```suggestion
    popd
```
