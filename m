From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Fri, 29 Dec 2023 20:05:49 +0000
Message-ID: <277597.rc1438396687@nixpkgs.nixlore.dev>
In-Reply-To: <277597.patch.6d1b499c70e4@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.patch.6d1b499c70e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438396687
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/man/man1
> +    install -m 755 mgitstatus $out/bin/${pname}
> +    install mgitstatus.1 $out/man/man1

suggestion: no need for `mkdir -p`

```suggestion
    install -Dm 755 mgitstatus -t $out/bin
    install -D mgitstatus.1 -t $out/man/man1
```
