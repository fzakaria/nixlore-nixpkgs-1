From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taguette: init at 1.4.1, nixos/taguette: init
Date: Tue, 13 May 2025 21:25:18 +0000
Message-ID: <406742.rc2087657417@nixpkgs.nixlore.dev>
In-Reply-To: <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev> <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742#discussion_r2087657417
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taguette/package.nix b/pkgs/by-name/ta/taguette/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  # Calibre is needed to convert documents. While it is available on MacOS, it
> +  # is only available on Linux via Nix. Therefore, making this as conditional
> +  # so that users on MacOS are not blocked by this.
> +  postFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
> +    wrapProgram $out/bin/taguette \
> +      --suffix PATH : ${lib.makeBinPath runtimeInputs}
> +  '';

IMO: this conditional should live on `runtimeInputs` instead (make it empty on non-Linux platforms). If the user wants to override `runtimeInputs` on MacOS, it will silently be dropped.
