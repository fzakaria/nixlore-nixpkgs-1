From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.calligra: 3.2.1 -> 4.0.1
Date: Fri, 27 Sep 2024 19:08:20 +0000
Message-ID: <344930.rc1779045381@nixpkgs.nixlore.dev>
In-Reply-To: <344930.rc1779042994@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev> <344930.rc1779042994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930#discussion_r1779045381
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/calligra/default.nix b/pkgs/kde/misc/calligra/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  # Recommended by the upstream packaging instructions. RELEASE_BUILD disables
> +  # unmaintained components, like Braindump, from being built, and KDE_NO_DEBUG_OUTPUT
> +  # is supposed to improve performance in the finished package.
> +  extraCmakeFlags = [
> +    "-DRELEASE_BUILD=true"
> +    ''-DCMAKE_CXX_FLAGS="-DKDE_NO_DEBUG_OUTPUT"''

From `README.PACKAGERS`:

> For alpha and beta packages, please build with debug output enabled, but for
production packages the -DCMAKE_CXX_FLAGS="-DKDE_NO_DEBUG_OUTPUT" is recommended.
A significant performance increase will be the result.
>
> All modules may not be ready for production release.
It is recommended to specify -DRELEASE_BUILD=true to exclude these modules.

Maybe a disabled-by-default condition is acceptable? Users can then override `debugOutput = true;` to build with debug output, but sustain the accompanying performance hit.
