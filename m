From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:36:38 +0000
Message-ID: <285233.rc1477165291@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477165291
X-GitHub-Login: abathur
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

I don't know if this env is likely to be runtime fragile or if we can count on it being set to the right thing, but my WIP did have a comment about looking in to the possibility of fixing it at build time.
