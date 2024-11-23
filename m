From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Sat, 23 Nov 2024 10:35:10 +0000
Message-ID: <353724.rc1855168308@nixpkgs.nixlore.dev>
In-Reply-To: <353724.rc1849134164@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.rc1849134164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1855168308
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --use-gl=desktop}}"
> +
> +    # Install desktop file if it exists

hm. maintenance here seems handled partly by @r-ryantm, generating automated update PRs that may be reviewed with less rigor than the original packaging PR.
if a new release were to move assets like this to a different name or directory, the present conditionals would yield a green package build, while hiding the fact their functionality may have broken.
it may be nicer to get the build to explicitly error on such changes, signalling to package maintainers that we might make a conscious decision on whether to repair the assets or drop them (or this check).
