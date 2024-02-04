From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-session: init at 23.10.3
Date: Sun, 04 Feb 2024 14:41:25 +0000
Message-ID: <283543.rc1477334361@nixpkgs.nixlore.dev>
In-Reply-To: <283543.rc1477247186@nixpkgs.nixlore.dev>
References: <283543@nixpkgs.nixlore.dev> <283543.rc1477247186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283543#discussion_r1477334361
X-GitHub-Login: OPNA2608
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

Predates the merge of that change, will rebase & apply this.
