From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Fri, 13 Sep 2024 20:10:16 +0000
Message-ID: <326699.r2303970788@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#pullrequestreview-2303970788
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Configure warns about some things that are still missing:

```
-- Could NOT find OpenGL (missing: OPENGL_opengl_LIBRARY OPENGL_glx_LIBRARY OPENGL_INCLUDE_DIR)
[...]
-- Checking for modules 'wayland-client>=1.18;wayland-egl;wayland-cursor;egl;xkbcommon>=0.5.0'
--   No package 'egl' found
[...]
-- Checking for modules 'libunwind;libunwind-generic'
--   No package 'libunwind' found
--   No package 'libunwind-generic' found
-- Checking for module 'libusb-1.0>=1.0.16'
--   No package 'libusb-1.0' found
-- Could NOT find LibUSB (missing: LibUSB_LIBRARY LibUSB_INCLUDE_PATH) (found version "LibUSB_VERSION-NOTFOUND")
```

I think this also needs the [`dlopen` workaround from our SDL2 packaging](https://github.com/NixOS/nixpkgs/blob/4f807e8940284ad7925ebd0a0993d2a1791acb2f/pkgs/development/libraries/SDL2/default.nix#L192-L217), so `sdl3` users don't need to worry about adding all the `dlopen`ed dependencies to their `LD_LIBRARY_PATH` / `rpath`?

There's also a test subdirectory with tests that we could run via
```nix
  cmakeFlags = [
    (lib.cmakeBool "SDL_TESTS" finalAttrs.finalPackage.doCheck)
  ];

  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```

Can we get them working? (Though I don't think `sdl2` runs them either, so :woman_shrugging:)
