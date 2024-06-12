From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Wed, 12 Jun 2024 16:00:21 +0000
Message-ID: <315205.rc1636737387@nixpkgs.nixlore.dev>
In-Reply-To: <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1636737387
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -8,8 +8,11 @@
>  , freetype
>  , glfw
>  , hicolor-icon-theme
> +, libxkbcommon
>  , pkg-config
>  , tbb
> +, wayland
> +, withWayland ? true

Add a separate block of build inputs, like this:

```nix
, capstone
, darwin
, dbus
, freetype
, glfw
, hicolor-icon-theme
, pkg-config
, tbb

, withWayland ? stdenv.isLinux
, libxkbcommon
, wayland
```

Note that we should also stick to pulling in Wayland dependencies on Linux systems only.
