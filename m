From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymembench: init at 0.4
Date: Sat, 10 Feb 2024 19:09:55 +0000
Message-ID: <287542.rc1485217593@nixpkgs.nixlore.dev>
In-Reply-To: <287542.patch.d6ea56801391@nixpkgs.nixlore.dev>
References: <287542@nixpkgs.nixlore.dev> <287542.patch.d6ea56801391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287542#discussion_r1485217593
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymembench/package.nix b/pkgs/by-name/ti/tinymembench/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "ssvb";
> +    repo = "tinymembench";
> +    rev = "v0.4";
> +    hash = "sha256-N6jHRLqVSNe+Mk3WNfIEBGtVC7Y6/sERVaeAD68LQJc=";
> +  };
> +
> +  installPhase = ''
> +    install -D tinymembench $out/bin/tinymembench

```suggestion
    runHook preInstall
    install -D tinymembench $out/bin/tinymembench
    runHook postInstall
```
https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
