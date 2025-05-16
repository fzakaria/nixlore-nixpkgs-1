From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 09:28:33 +0000
Message-ID: <407566.rc2092696370@nixpkgs.nixlore.dev>
In-Reply-To: <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2092696370
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,68 @@
> [...]
>          util-linux
> +        mergerfs
> +        attr
>        ]
>      }
>      runHook postInstall
>    '';
> +  postInstall = "installManPage man/try.1.gz";

nit: but I would install the manpages with the binary too.
```suggestion
        attr
      ]
    }
    installManPage man/try.1.gz
    runHook postInstall
  '';
```
