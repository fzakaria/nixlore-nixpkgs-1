From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: init at 0.32.0
Date: Wed, 08 Nov 2023 21:36:21 +0000
Message-ID: <265288.rc1387226055@nixpkgs.nixlore.dev>
In-Reply-To: <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
References: <265288@nixpkgs.nixlore.dev> <265288.patch.8222fa33b338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265288#discussion_r1387226055
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland/plugins.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, gcc13Stdenv
> +, hyprland
> +}:

```suggestion
{ lib
, fetchFromGitHub
, pkg-config
, gcc13Stdenv
, hyprland
, callPackage
}:
```

How about this? This way each plugin can specify its dependencies like a normal package would.
