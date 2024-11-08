From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-flatland: init at 0-unstable-2024-04-13
Date: Fri, 08 Nov 2024 12:05:28 +0000
Message-ID: <324395.rc1834296645@nixpkgs.nixlore.dev>
In-Reply-To: <324395.patch.5a1e1f65a908@nixpkgs.nixlore.dev>
References: <324395@nixpkgs.nixlore.dev> <324395.patch.5a1e1f65a908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324395#discussion_r1834296645
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  passthru.updateScript = writeScript "stardust-xr-flatland-update" ''
> +    source ${builtins.head (unstableGitUpdater { })}
> +    cp $tmpdir/Cargo.lock ./pkgs/by-name/st/stardust-xr-flatland/Cargo.lock
> +  '';

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
