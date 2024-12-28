From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 01:51:17 +0000
Message-ID: <368171.rc1898773853@nixpkgs.nixlore.dev>
In-Reply-To: <368171.rc1898771191@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev> <368171.rc1898771191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#discussion_r1898773853
X-GitHub-Login: 4evy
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

I initially kept it at the top since it was easier for me to parse it. I was messing around for the last 20 minutes and came up with this:

https://github.com/NixOS/nixpkgs/blob/625e9b07d80ae695739e4f241679c99058714431/pkgs/by-name/ra/raycast/package.nix#L70-L71

Let me know if there is a more elegant/better way to parse my way to the hashes
