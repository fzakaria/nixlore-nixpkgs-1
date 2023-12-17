From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Sun, 17 Dec 2023 02:02:25 +0000
Message-ID: <269750.rc1428986382@nixpkgs.nixlore.dev>
In-Reply-To: <269750.patch.e476dfaab356@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev> <269750.patch.e476dfaab356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#discussion_r1428986382
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snippetexpanderx/package.nix b/pkgs/by-name/sn/snippetexpanderx/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    snippetexpanderd
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m555 snippetexpanderx $out/bin/
> +    installManPage snippetexpanderx.1
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    install -m555 snippetexpanderx $out/bin/
    installManPage snippetexpanderx.1
    runHook postInstall
  '';
```
