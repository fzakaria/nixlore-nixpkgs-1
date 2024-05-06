From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Mon, 06 May 2024 17:08:07 +0000
Message-ID: <308951.rc1591314284@nixpkgs.nixlore.dev>
In-Reply-To: <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1591314284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  passthru.tests.version =
> +    let
> +      tester = stdenv.mkDerivation rec {

Something like:

```suggestion
      tester = callPackage ./tests/001-version.nix { };
```

and move the expression to a file.
