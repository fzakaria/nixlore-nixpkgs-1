From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 08:12:28 +0000
Message-ID: <287169.rc1482570553@nixpkgs.nixlore.dev>
In-Reply-To: <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1482570553
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -11,23 +11,20 @@ pure and explicit at build-time, at the cost of introducing an extra indirection
> [...]
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
>  }
>  ```
>  
> -It is important to import Qt modules directly, that is: `qtbase`, `qtdeclarative`, etc. *Do not* import Qt package sets such as `qt5` because the Qt versions of dependencies may not be coherent, causing build and runtime failures.
> -
> -Additionally all Qt packages must include `wrapQtAppsHook` in `nativeBuildInputs`, or you must explicitly set `dontWrapQtApps`.
> +Any Qt package should include `wrapQtAppsHook` in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.

`qt6.qtbase` and `qt6.qtwayland` are removed (https://github.com/NixOS/nixpkgs/pull/174946) from `qt6.wrapQtAppsHook`, and `qt6.qtwayland` is often ignored by maintainers using Xorg. Should we remind them of the problem?

(At the same time, there is also a PR which adds them back https://github.com/NixOS/nixpkgs/pull/269674)
