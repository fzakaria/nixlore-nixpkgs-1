From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.37.1 -> 0.38.1; hyprcursor: 0.1.5 -> 0.1.6; hyprlandPlugins.hy3: 0.36.0-unstable-2024-03-06 -> 0.38.0
Date: Sun, 07 Apr 2024 15:49:05 +0000
Message-ID: <301899.rc1555000261@nixpkgs.nixlore.dev>
In-Reply-To: <301899.rc1554651062@nixpkgs.nixlore.dev>
References: <301899@nixpkgs.nixlore.dev> <301899.rc1554651062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301899#discussion_r1555000261
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/fix-icon-dirs.patch b/pkgs/by-name/hy/hyprcursor/fix-icon-dirs.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/libhyprcursor/hyprcursor.cpp
> ++++ b/libhyprcursor/hyprcursor.cpp
> +@@ -14,7 +14,7 @@
> + using namespace Hyprcursor;
> +
> + // directories for lookup
> +-constexpr const std::array<const char*, 1> systemThemeDirs = {"/usr/share/icons"};
> ++constexpr const std::array<const char*, 2> systemThemeDirs = {"/usr/share/icons", "/run/current-system/sw/share/icons"};

What if you change it to remove `/usr/share/icons` completely?

I agree I should do a more extensive review of the code and try to patch it properly.
