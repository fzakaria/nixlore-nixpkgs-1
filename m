From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-session: init at 23.10.3
Date: Sun, 04 Feb 2024 09:57:03 +0000
Message-ID: <283543.rc1477247186@nixpkgs.nixlore.dev>
In-Reply-To: <283543.patch.6bb7d0d790a3@nixpkgs.nixlore.dev>
References: <283543@nixpkgs.nixlore.dev> <283543.patch.6bb7d0d790a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283543#discussion_r1477247186
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-session/package.nix b/pkgs/by-name/ay/ayatana-indicator-session/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-m2+qZxBrarenR41M41mCteFRXIEGkVDavRWQwM3G4tk=";
> +  };
> +
> +  postPatch = ''
> +    # Queries systemd user unit dir via pkg_get_variable, can't override prefix
> +    substituteInPlace data/CMakeLists.txt \
> +      --replace 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'set(SYSTEMD_USER_DIR "''${CMAKE_INSTALL_PREFIX}/lib/systemd/user")' \

```suggestion
      --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'set(SYSTEMD_USER_DIR "''${CMAKE_INSTALL_PREFIX}/lib/systemd/user")' \
```
