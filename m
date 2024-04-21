From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Sun, 21 Apr 2024 15:12:57 +0000
Message-ID: <302269.rc1573809959@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1573809959
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin $out/share/man/man1
> +    install -m755 srm sdmem sswap sfill $out/bin/
> +    install -m644 *.1 $out/share/man/man1/

needing `installShellFiles` in `nativeBuildInputs`

```suggestion
    installManPage *.1
```
