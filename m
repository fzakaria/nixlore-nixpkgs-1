From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pimsync: init at 0.1.0
Date: Wed, 01 Jan 2025 14:54:36 +0000
Message-ID: <369933.rc1900413166@nixpkgs.nixlore.dev>
In-Reply-To: <369933.patch.e4e35bba8503@nixpkgs.nixlore.dev>
References: <369933@nixpkgs.nixlore.dev> <369933.patch.e4e35bba8503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369933#discussion_r1900413166
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildPhase = ''
> +    make build
> +  '';
> +
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';

Generally, you want to avoid editing the phase themselves:
```suggestion
  makeFlags = [
    "build"
    "PREFIX=${placeholder "out"}"
  ];
```
