From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:35:43 +0000
Message-ID: <307833.rc1583913743@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583913743
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  dontInstall = true;
> +  dontFixup = true;
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    install -m444 sse2neon.h $out/lib/
> +  '';

Why not:

```nix
installPhase = ''
  runHook preInstall

  mkdir -p $out/lib
  install -m444 sse2neon.h $out/lib/

  runHook postInstall
'';
```

And why `dontFixup`?
