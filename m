From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:41:20 +0000
Message-ID: <396618.rc2030265055@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030265055
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    runHook preInstall
> +
> +    installBin pkg-config
> +    installManPage u-config.1
> +
> +    mkdir -p "$out/share/aclocal"
> +    substitute ${finalAttrs.pkgM4} "$out/share/aclocal/pkg.m4" \
> +      --subst-var-by VERSION ${lib.escapeShellArg finalAttrs.version}

I'd personally do that in the wrapped version, leaving the unwrapped without this. Also, the [`pkgconf` version](https://gitea.treehouse.systems/ariadne/pkgconf/raw/branch/master/pkg.m4) has some minor improvements, so we could use that one instead of the `pkg-config`'s.
