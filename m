From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 07:45:32 +0000
Message-ID: <287169.rc1482539996@nixpkgs.nixlore.dev>
In-Reply-To: <287169.rc1482522995@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.rc1482522995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1482539996
X-GitHub-Login: Aleksanaa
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

Is it possible to use syntax like this:
```nix
{
  # in all-packages.nix
  a = callPackage ./... { }; # not needed in by-name though
  a-qt5 = callPackage ./... { qt6 = qt5; };
}
```
Or if we can't make the two Qt sets consistent:

```nix
{ lib
, something
, qt6
, libsForQt5
, qtVersion? "6"
, ...
}:

something.makePackage {
  ...
  buildInputs = [
     ...
  ] ++ lib.optionals (qtVersion == "6") [
    ...
  ] ++ lib.optionals (qtVersion == "5") [
    ...
  ];
}
```
