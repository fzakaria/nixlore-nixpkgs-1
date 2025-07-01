From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 01 Jul 2025 07:43:55 +0000
Message-ID: <421200.rc2176686111@nixpkgs.nixlore.dev>
In-Reply-To: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2176686111
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +
> +    install -m755 -t $out/bin bin/jib

```suggestion
    runHook preInstall
    install -m755 -t $out/bin bin/jib
    runHook postInstall
```

This will allow the user to run extra code before or after the install phase.
