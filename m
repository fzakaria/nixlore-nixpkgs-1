From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 15:19:58 +0000
Message-ID: <287169.rc1483153767@nixpkgs.nixlore.dev>
In-Reply-To: <287169.rc1482522995@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.rc1482522995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1483153767
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -11,23 +11,20 @@ pure and explicit at build-time, at the cost of introducing an extra indirection
> [...]
> -It is important to import Qt modules directly, that is: `qtbase`, `qtdeclarative`, etc. *Do not* import Qt package sets such as `qt5` because the Qt versions of dependencies may not be coherent, causing build and runtime failures.
> -
> -Additionally all Qt packages must include `wrapQtAppsHook` in `nativeBuildInputs`, or you must explicitly set `dontWrapQtApps`.
> +Any Qt package should include `wrapQtAppsHook` in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.
>  
> -`pkgs.callPackage` does not provide injections for `qtbase` or the like.
> -Instead you want to either use `pkgs.libsForQt5.callPackage`, or `pkgs.qt6Packages.callPackage`, depending on the Qt version you want to use.
> +If your package can be built with multiple Qt versions, you may want to take Qt modules as separate arguments (`qtbase`, `qtdeclarative` etc.), and then instantiate the package with `pkgs.libsForQt5.callPackage`, or `pkgs.qt6Packages.callPackage`, depending on the Qt version you want to use.

For top-level attrs, I'd rather discourage these custom callPackages entirely, as all they're really doing is masking which package set the expression args come from.
