From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-kiara: init at 0-unstable-2024-07-07
Date: Thu, 31 Oct 2024 08:17:37 +0000
Message-ID: <324404.rc1824054745@nixpkgs.nixlore.dev>
In-Reply-To: <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
References: <324404@nixpkgs.nixlore.dev> <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324404#discussion_r1824054745
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-kiara/package.nix b/pkgs/by-name/st/stardust-xr-kiara/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    };
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  passthru.updateScript = writeScript "stardust-xr-kiara-update" ''
> +    source ${builtins.head (unstableGitUpdater { })}
> +    cp $tmpdir/Cargo.lock ./pkgs/by-name/st/stardust-xr-kiara/Cargo.lock
> +  '';

`nix-update` can also do unstable updates.

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
