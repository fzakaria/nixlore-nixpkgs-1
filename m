From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui: add docking and multi-viewports support, 1.91.4 -> 1.91.9b
Date: Fri, 04 Apr 2025 17:37:18 +0000
Message-ID: <394529.rc2029207073@nixpkgs.nixlore.dev>
In-Reply-To: <394529.rc2022951139@nixpkgs.nixlore.dev>
References: <394529@nixpkgs.nixlore.dev> <394529.rc2022951139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394529#discussion_r2029207073
X-GitHub-Login: hexadecimalDinosaur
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

I think there are enough programs that use the docking version of ImGui that creating an option for it so that not every dependent package has to do `overrideAttrs` and maintain their own up to date version of ImGui would be worthwhile
