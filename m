From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 16:45:18 +0000
Message-ID: <300917.rc1552063365@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552063365
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-api/package.nix b/pkgs/by-name/cr/crabfit-api/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  patches = [ ./01-listening-address.patch ];
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "google-cloud-0.2.1" = "sha256-3/sUeAXnpxO6kzx5+R7ukvMCEM001VoEPP6HmaRihHE=";
> +    };
> +  };

I'm not too familiar with cargo/rust, but why does using the upstream lockfile not work here?
```suggestion
  cargoLock = {
    lockFile = ${src}/Cargo.lock;
    outputHashes = {
      "google-cloud-0.2.1" = "sha256-3/sUeAXnpxO6kzx5+R7ukvMCEM001VoEPP6HmaRihHE=";
    };
  };
```
since upstream has one https://github.com/GRA0007/crab.fit/blob/main/api/Cargo.lock
