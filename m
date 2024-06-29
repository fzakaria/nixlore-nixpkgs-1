From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 13:18:53 +0000
Message-ID: <272380.rc1659820526@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659820526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18667,10 +18671,17 @@ with pkgs;
> [...]
> +  gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
> +  gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle-unwrapped = gradle_8-unwrapped;
> +
> +  gradle_6 = wrapGradle gradle_6-unwrapped;
> +  gradle_7 = wrapGradle gradle_7-unwrapped;
> +  gradle_8 = wrapGradle gradle_8-unwrapped;
> +  gradle = wrapGradle gradle-unwrapped;

The `pkgs/by-name` CI complains about this, but I don't see a good alternative.
I think we could merge this anyway, and that shouldn't cause any other PRs to fail that check, because it is designed to only fail for regressions in the actual PR.

cc @infinisil
