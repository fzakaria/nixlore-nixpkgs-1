From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: refactor
Date: Sun, 06 Apr 2025 20:42:52 +0000
Message-ID: <392398.rc2030265463@nixpkgs.nixlore.dev>
In-Reply-To: <392398.rc2030261595@nixpkgs.nixlore.dev>
References: <392398@nixpkgs.nixlore.dev> <392398.rc2030261595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392398#discussion_r2030265463
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -143,42 +141,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      (cmakeBool "USE_SYSTEM_LIBS" true)
> -      (cmakeBool "DISABLE_SYSTEM_DYNARMIC" true)
> -      (cmakeBool "DISABLE_SYSTEM_GLSLANG" true)
> -      (cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
> -      (cmakeBool "DISABLE_SYSTEM_VMA" true)
> -      (cmakeBool "DISABLE_SYSTEM_XBYAK" true)
> -      (cmakeBool "ENABLE_QT" enableQt)
> -      (cmakeBool "ENABLE_SDL2_FRONTEND" enableSdl2Frontend)

Sorry for the inconvenience. As it can be seen [here](https://github.com/azahar-emu/azahar/blob/master/CMakeLists.txt#L73), the ENABLE_SDL2_FRONTEND option is disabled by default, so this option might be the problem. I disabled it because somewhere the devs said it was a mess but I didn't know it had a usecase. I'm not at home right now, so if you could open a PR, I would be glad to accept it.
