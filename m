From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-protocols: init at 0-unstable-2024-01-11
Date: Tue, 16 Jan 2024 18:39:42 +0000
Message-ID: <281025.rc1453847190@nixpkgs.nixlore.dev>
In-Reply-To: <281025.patch.a42d93aa85eb@nixpkgs.nixlore.dev>
References: <281025@nixpkgs.nixlore.dev> <281025.patch.a42d93aa85eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281025#discussion_r1453847190
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "e65fa5e2bb47e51656221657049bd3f88ae9dae5";
> +    hash = "sha256-vj7Wm1uJ5ULvGNEwKznNhujCZQiuntsWMyKQbIVaO/Q=";
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ wayland ];

```suggestion
  nativeBuildInputs = [ wayland-scanner ];
```

`pkg-config` seems unused and `wayland`/`wayland-scanner` are only used as native build inputs, not as host build inputs
