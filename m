From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat-cli: init at 1.1.0
Date: Wed, 03 Jan 2024 03:07:02 +0000
Message-ID: <275801.rc1440024892@nixpkgs.nixlore.dev>
In-Reply-To: <275801.rc1439784062@nixpkgs.nixlore.dev>
References: <275801@nixpkgs.nixlore.dev> <275801.rc1439784062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275801#discussion_r1440024892
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-0rOGZEMSPIU3gK31X8uozhMh/82HGbcCpGOGKZ0qvrc=";
> +  };
> +
> +  vendorHash = "sha256-DtEXgGYSkWO876so6LEOkhVwDt/zrflDZdY4O2lz1mw=";
> +
> +  patches = [
> +    ./mock-fix.patch
> +  ];

Without the patch you should be running into an issue with an undefined import during the `checkPhase` as well as a build failure (like the one present in Ofborg). I've opt'd to just disable checks for the time being in https://github.com/NixOS/nixpkgs/pull/275801/commits/bdb26d9888843a58c8c9819af9035d07fe8504d0
