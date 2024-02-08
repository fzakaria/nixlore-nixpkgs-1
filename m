From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 08:07:29 +0000
Message-ID: <287169.rc1482560138@nixpkgs.nixlore.dev>
In-Reply-To: <287169.rc1482522995@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.rc1482522995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1482560138
X-GitHub-Login: K900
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

I generally don't think we should be having two versions of every single package that _can_ be built with both Qt versions. It's fine to use whatever is preferred upstream, and multiple versions can be added if there's actual demand for them and the maintenance costs aren't too much.
