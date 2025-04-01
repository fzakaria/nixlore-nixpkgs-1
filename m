From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui: add docking and multi-viewports support, 1.91.4 -> 1.91.9b
Date: Tue, 01 Apr 2025 14:12:43 +0000
Message-ID: <394529.rc2022951139@nixpkgs.nixlore.dev>
In-Reply-To: <394529.patch.c98699be130b@nixpkgs.nixlore.dev>
References: <394529@nixpkgs.nixlore.dev> <394529.patch.c98699be130b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394529#discussion_r2022951139
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -41,9 +41,27 @@
>    IMGUI_FREETYPE ? false,
>    IMGUI_FREETYPE_LUNASVG ? false,
>    IMGUI_USE_WCHAR32 ? false,
> -}@args:
> +  # Enable docking and multi-viewports features[^2]
> +  # [^2]: https://github.com/ocornut/imgui/wiki/Docking
> +  dockingSupport ? false,

Thanks for the contribution and for volunteering to maintain the package! Reflecting if we really want a boolean argument here, or just `overrideAttrs (_: { src = ...; })`
