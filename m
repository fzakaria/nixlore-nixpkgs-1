From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: add wrapGAppsHook3
Date: Fri, 13 Jun 2025 10:03:02 +0000
Message-ID: <415737.rc2144684739@nixpkgs.nixlore.dev>
In-Reply-To: <415737.patch.f2f66b47053b@nixpkgs.nixlore.dev>
References: <415737@nixpkgs.nixlore.dev> <415737.patch.f2f66b47053b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415737#discussion_r2144684739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>      qmake
>      qttools
>      wrapQtAppsHook
> +    wrapGAppsHook3

You still need to add

```
dontWrapGApps = true;

preFixup = ''
  qtWrapperArgs+=(''${gappsWrapperArgs[@]})
'';
```

Or the other way around, to avoid wrapping the binary twice.
