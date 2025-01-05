From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 05 Jan 2025 11:16:27 +0000
Message-ID: <310138.rc1903248560@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1874595678@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1874595678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1903248560
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --add-needed "libXxf86vm.so.1" \
> +      --add-needed "libdbus-1.so.3" \
> +      --add-needed "libudev.so.1" \
> +      --add-needed "libvulkan.so.1" \
> +      --add-needed "libwayland-client.so.0" \
> +      --add-needed "libwayland-cursor.so.0" \
> +      --add-needed "libwayland-egl.so.1" \
> +      --add-needed "libxkbcommon.so.0"

Sorry, meant `runtimeDependencies`. It's a part of autoPatchelfHook

From that [chapter](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook) in the manual:

> You can also specify a runtimeDependencies variable which lists dependencies to be unconditionally added to rpath of all executables. This is useful for programs that use dlopen to load libraries at runtime.

This allows you to just put these libraries into that list instead of adding all of these flags
