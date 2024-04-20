From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:43:37 +0000
Message-ID: <303682.rc1573383038@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573383038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -1,8 +1,77 @@
> [...]
> +  vcpkg,
> +  SDL2,
> +
> +  # The intent is to mirror vcpkg's flags[^1],
> +  # but we limit our attention to Linux and glfw3 for now
> +  # [^1]: https://github.com/microsoft/vcpkg/blob/095ee06e7f60dceef7d713e3f8b1c2eb10d650d7/ports/imgui/CMakeLists.txt#L33-L108
> +  withGLLoader ? !libGL.meta.unsupported,
> +  withFeatures ?

Not allowing to overwrite a single decision but only everything is no that great
