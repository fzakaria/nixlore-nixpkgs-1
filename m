From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 07 Nov 2024 07:17:38 +0000
Message-ID: <352419.rc1832168842@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1832168842
X-GitHub-Login: K900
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
> +            echo >&2 "Error: neither wrapQtAppsHook nor wrapQtAppsNoGuiHook are used, and dontWrapQtApps is not set either."

At this point I wonder if this is better written as an imperative. "something something add wrapQtApps(NoGui)Hook or set dontWrapQtApps"?
