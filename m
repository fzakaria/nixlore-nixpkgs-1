From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 31 Oct 2024 01:56:33 +0000
Message-ID: <352419.rc1823678427@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823678427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
> @@ -75,9 +75,9 @@ else # Only set up Qt once.
>      fi
>  
>      qtPreHook() {
> -        # Check that wrapQtAppsHook is used, or it is explicitly disabled.
> +        # Check that wrapQtAppsHook/wrapQtAppsNoGuiHook is used, or it is explicitly disabled.
>          if [[ -z "$__nix_wrapQtAppsHook" && -z "$dontWrapQtApps" ]]; then
> -            echo >&2 "Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set."
> +            echo >&2 "Error: wrapQtAppsHook and wrapQtAppsNoGuiHook are not used, and dontWrapQtApps is not set."

```suggestion
            echo >&2 "Error: neither wrapQtAppsHook or wrapQtAppsNoGuiHook are used, and dontWrapQtApps is not set either."
```
