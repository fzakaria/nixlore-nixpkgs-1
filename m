From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Thu, 23 May 2024 11:39:16 +0000
Message-ID: <303682.rc1611521463@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1611521463
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -1,8 +1,66 @@
> [...]
> +  IMGUI_BUILD_GLUT_BINDING ? false,
> +  IMGUI_BUILD_METAL_BINDING ? stdenv.isDarwin,
> +  IMGUI_BUILD_OPENGL2_BINDING ? false,
> +  IMGUI_BUILD_OPENGL3_BINDING ?
> +    IMGUI_BUILD_SDL2_BINDING || IMGUI_BUILD_GLFW_BINDING || IMGUI_BUILD_GLUT_BINDING,
> +  IMGUI_BUILD_OSX_BINDING ? false,
> +  IMGUI_BUILD_SDL2_BINDING ?
> +    !IMGUI_BUILD_GLFW_BINDING && !SDL2.meta.unsupported && !libGL.meta.unsupported,

I decided to replace lists and maps with the boilerplate. It's stupid and easy to get lost in when editing, but it makes more sense as an interface and mimics vcpkg options exactly. Most of these options currently set `broken = true`, but the default instantiations like SDL/glfw3 on linux work as expected
