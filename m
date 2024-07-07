From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Sun, 07 Jul 2024 09:10:33 +0000
Message-ID: <308515.rc1667645035@nixpkgs.nixlore.dev>
In-Reply-To: <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1667645035
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyra-cursors/package.nix b/pkgs/by-name/ly/lyra-cursors/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      runHook preInstall
> +
> +      cp "$src" "$out"
> +      chmod +x "$out"
> +      patchShebangs "$out"
> +
> +      runHook postInstall
> +    '';

I believe the fixup phase will handle the shebang if you don’t disable it.
