From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 20:02:17 +0000
Message-ID: <309327.rc2070733636@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070733636
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --set OLYMPUS_MINIINSTALLER_WRAPPER "${miniinstaller-wrapper}" \
> +      --set OLYMPUS_SKIP_SCHEME_HANDLER_CHECK "${if skipHandlerCheck then "1" else "0"}"
> +  '';
> +
> +  passthru = {
> +    unwrapped = olympus-unwrapped;
> +    updateScript = ./update.sh;
> +  };

Because you expose the unwrapped package as `olympus-unwrapped` directly, there is no need to expose as `olympus.passthru.unwrapped`, and the update script should be placed in `olympus-unwrapped` instead.
