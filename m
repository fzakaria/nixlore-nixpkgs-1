From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sat, 26 Apr 2025 20:26:34 +0000
Message-ID: <350065.rc2061599626@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2061599626
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    "${mediainfo}/bin"
> +  ];
> +  runtimeDeps = [ rhash ];
> +
> +  passthru.tests.shoko = nixosTests.shoko;

Since https://github.com/Mic92/nix-update/releases/tag/1.10.0, `nix-update-script` can also update `deps.json`
```suggestion
  passthru = {
    tests.shoko = nixosTests.shoko;
    updateScript = nix-update-script { };
  };
```
