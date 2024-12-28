From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 01:27:39 +0000
Message-ID: <368171.rc1898771191@nixpkgs.nixlore.dev>
In-Reply-To: <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.patch.625e9b07d80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898771191
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
> @@ -3,21 +3,37 @@
> [...]
> +        name = "Raycast.dmg";
> +        url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=arm";
> +        hash = hashes.${stdenvNoCC.system};
> +      };
> +      x86_64-darwin = fetchurl {
> +        name = "Raycast.dmg";
> +        url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=x86_64";
> +        hash = hashes.${stdenvNoCC.system};

small nit
is there a reason for not pulling the hashes directly down here?
i strongly prefer the having the hashes right where they are needed instead of in the let-in above 😂
