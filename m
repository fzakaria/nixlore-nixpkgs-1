From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: init at 4.1.00
Date: Mon, 16 Oct 2023 04:40:16 +0000
Message-ID: <261316.rc1360096979@nixpkgs.nixlore.dev>
In-Reply-To: <261316.r1679081147@nixpkgs.nixlore.dev>
References: <261316@nixpkgs.nixlore.dev> <261316.r1679081147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261316#discussion_r1360096979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kokkos/default.nix b/pkgs/development/libraries/kokkos/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DKokkos_ENABLE_TESTS=ON"

```suggestion
    (lib.cmakeBool "Kokkos_ENABLE_TESTS" true)
```
