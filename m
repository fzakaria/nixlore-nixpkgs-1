From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 03 Dec 2026 23:39:01 +0000
Message-ID: <596440.rc4793136629@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4793136629
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203233901.XoD8BvgyOw_m9EhpWKEWThMgMD5gM-nT-4QaNndmGaE@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
> +      lib.makeLibraryPath [
> +        gamemode
> +      ]
> +    })
> +  '';

replace this by adding `autoPatchelfHook` to `nativeBuildInputs` and adding `gamemode` to `runtimeDependencies` - check https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook for more info
