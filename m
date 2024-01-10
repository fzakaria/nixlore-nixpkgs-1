From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Wed, 10 Jan 2024 21:20:37 +0000
Message-ID: <279790.rc1447984514@nixpkgs.nixlore.dev>
In-Reply-To: <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1447984514
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-cFj4IwDyiwQDSYLCcloMQ83T8MOtMcKsyMilfrZOyHs=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/powersploit
> +    cp -a --no-preserve=ownership * $out/share/powersploit

```suggestion
    cp -a * $out/share/powersploit
```

no need to change, just noting that nix changes ownership of files anyways
