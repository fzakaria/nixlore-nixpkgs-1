From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freesweep: 1.0.2 -> 1.0.2-unstable-2024-04-19
Date: Sat, 25 Jan 2025 15:07:17 +0000
Message-ID: <373800.rc1929559780@nixpkgs.nixlore.dev>
In-Reply-To: <373800.patch.d43db7865db3@nixpkgs.nixlore.dev>
References: <373800@nixpkgs.nixlore.dev> <373800.patch.d43db7865db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373800#discussion_r1929559780
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freesweep/package.nix b/pkgs/by-name/fr/freesweep/package.nix
> @@ -41,7 +51,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "freesweep";
>      homepage = "https://github.com/rwestlund/freesweep";
>      license = licenses.gpl2Only;
> -    maintainers = with maintainers; [ ];
> +    maintainers = [ maintainers.sanana ];

It's fine to use `with` scoped to an array, so

```suggestion
    maintainers = with maintainers; [ sanana ];
```

or rather even

```suggestion
    maintainers = with lib.maintainers; [ sanana ];
```

if you want to get ahead of https://github.com/NixOS/nixpkgs/issues/371862
