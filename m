From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Tue, 16 Apr 2024 09:30:14 +0000
Message-ID: <303682.rc1567048445@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.c74ce2482afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1567048445
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -1,8 +1,77 @@
> [...]
> +  # [^1]: https://github.com/microsoft/vcpkg/blob/095ee06e7f60dceef7d713e3f8b1c2eb10d650d7/ports/imgui/CMakeLists.txt#L33-L108
> +  withGLLoader ? !libGL.meta.unsupported,
> +  withFeatures ?
> +    lib.optionals (!glfw.meta.unsupported) [ "glfw" ]
> +    ++ lib.optionals (!SDL2.meta.unsupported) [ "sdl2" ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ "opengl3" ]
> +    ++ lib.optionals stdenv.isDarwin [ "metal" ]
> +    ++ lib.optionals stdenv.hostPlatform.isAndroid [ "android" ],

I'm quite unhappy about making this a list instead of individual `bool` attributes, but OTOH there's the issue of making a consistent mapping from the nix expression's arguments to vcpkg/cmake options and I'd rather not over-engineer it now
