From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfreeze: init at 0-unstable-2024-05-23
Date: Fri, 24 May 2024 01:27:54 +0000
Message-ID: <314114.rc1612557949@nixpkgs.nixlore.dev>
In-Reply-To: <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
References: <314114@nixpkgs.nixlore.dev> <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314114#discussion_r1612557949
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "069dea0b832bd5b7a7872a57bd53f51cd377f206";
> +    hash = "sha256-3btFzZbkHT6kBBA3M7OwFsD710VpMiHSXIpHmvCD/es=";
> +  };
> +
> +  cargoHash = "sha256-3OjZhWAgfmMZ0OGeRawk3KZpPqz1QCVkwsyGM+E7o88=";
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +

```suggestion
  cargoHash = "sha256-3OjZhWAgfmMZ0OGeRawk3KZpPqz1QCVkwsyGM+E7o88=";

```

You don't need both `cargoHash` and `cargoLock.lockFile`.
`cargoLock.lockFile` is needed when the upstream `Cargo.lock` lists git dependencies, because those aren't supported by `cargoHash` (yet).

But this isn't the case here, so please remove `cargoLock.lockFile` and your vendored `Cargo.lock`.
