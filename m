From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Mon, 10 Feb 2025 11:15:18 +0000
Message-ID: <356831.rc1948863271@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.c9742f6200d5@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.c9742f6200d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1948863271
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matlab/package.nix b/pkgs/by-name/ma/matlab/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +        dontConfigure = true;
> +        dontBuild = true;
> +        dontFixup = true;
> +
> +        installPhase = ''
> +          # As mpm is bubblewrapped, it cannot write to $out directly
> +          # https://github.com/NixOS/nixpkgs/issues/239017
> +          ${lib.getExe matlab-package-manager} install --source "$src" --destination matlab --products "''${products[@]}"

This line implies that `$src` is already a directory, which contradicts the unpacking logic above.
