From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtmultimedia: fix mingw support
Date: Fri, 26 Apr 2024 11:23:02 +0000
Message-ID: <306866.rc1580890729@nixpkgs.nixlore.dev>
In-Reply-To: <306866.patch.a83bb5b50a74@nixpkgs.nixlore.dev>
References: <306866@nixpkgs.nixlore.dev> <306866.patch.a83bb5b50a74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306866#discussion_r1580890729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -40,6 +40,8 @@ qtModule {
>    patches = lib.optionals stdenv.hostPlatform.isMinGW [
>      ../patches/qtmultimedia-windows-no-uppercase-libs.patch
>      ../patches/qtmultimedia-windows-resolve-function-name.patch
> +  ] ++ [
> +    ../patches/fix-qtgui-include-incorrect-case.patch

```suggestion
  patches = [
    ../patches/fix-qtgui-include-incorrect-case.patch
  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
    ../patches/qtmultimedia-windows-no-uppercase-libs.patch
    ../patches/qtmultimedia-windows-resolve-function-name.patch
```
