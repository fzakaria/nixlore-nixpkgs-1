From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 07:04:12 +0000
Message-ID: <285233.rc1477191229@nixpkgs.nixlore.dev>
In-Reply-To: <285233.rc1477165291@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.rc1477165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477191229
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +      scripts = [ "bin/xdg-desktop-icon" ];
> +      interpreter = "${bash}/bin/bash";
> +      inputs = commonDeps;
> +      fake.external = commonFakes ++ [
> +        "gconftool-2"
> +        "xdg-user-dir"
> +      ];
> +      keep."$KDE_SESSION_VERSION" = true;

It is currently not, but will be when we ship Plasma 5 and 6 both.
