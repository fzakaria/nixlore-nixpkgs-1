From: "ian-h-chamberlain" <ian-h-chamberlain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: refactor
Date: Sun, 06 Apr 2025 20:29:49 +0000
Message-ID: <392398.rc2030261595@nixpkgs.nixlore.dev>
In-Reply-To: <392398.patch.5a396598ed9e@nixpkgs.nixlore.dev>
References: <392398@nixpkgs.nixlore.dev> <392398.patch.5a396598ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392398#discussion_r2030261595
X-GitHub-Login: ian-h-chamberlain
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

@arthsmn I think this change made it so that the SDL2 frontend can no longer be enabled without `overrideAttrs`; attempting to run the package with `-n` or `--no-gui` arg results in the message
```
Cannot use SDL frontend as it was disabled at compile time. Exiting.
```

Looking at the [CMake options](https://github.com/azahar-emu/azahar/blob/master/CMakeLists.txt#L72-L73), I think both flags are needed to actually end up with a usable SDL2 frontend? Do you think it would make sense to have something like this?

```nix
cmakeFlags = [
  # ...
  (cmakeBool "ENABLE_SDL2" enableSDL2)
  (cmakeBool "ENABLE_SDL2_FRONTEND" enableSDL2)
];
```

I'm happen to open a PR if it makes sense to change like this (or perhaps add a different flag for the frontend?)
