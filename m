From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:12:47 +0000
Message-ID: <307833.rc1585962597@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585962597
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontInstall = true;
> +  # use postBuild instead of installPhase, because the build
> +  # in itself doesn't produce any ($out) output
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    install -m444 sse2neon.h $out/lib/
> +  '';

Any reasons against a custom `installPhase`, e.g.?
```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm444 sse2neon.h $out/lib/
    runHook postInstall
  '';
```
