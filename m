From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Sun, 21 Apr 2024 03:30:12 +0000
Message-ID: <305525.rc1573574955@nixpkgs.nixlore.dev>
In-Reply-To: <305525.patch.5aac05258dd0@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev> <305525.patch.5aac05258dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#discussion_r1573574955
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lc0/package.nix b/pkgs/by-name/lc/lc0/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    meson
> +    cmake
> +    ninja
> +    pkg-config
> +    python3
> +    zlib
> +    gtest
> +  ];

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    python3
  ];
  
  buildInputs = [
    eigen
    gtest
    zlib
  ];
```

see https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies
doesn't seem like cmake is needed either
