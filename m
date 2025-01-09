From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 09 Jan 2025 12:29:58 +0000
Message-ID: <369915.rc1908708329@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r1908708329
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +          gamemode.lib
> +          mangohud-lib
> +        ]
> +        ++ additionalLibs;
> +
> +      runtimePrograms = [
> +        xrandr
> +        mesa-demos

I missed this on my last review; we should probably also add `glxinfo` here. If I recall correctly from writing the flake in the upstream PolyMC repo, some older LWJGL version will invoke the command and fail to launch if the program isn't present.
