From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sun, 03 Nov 2024 04:04:29 +0000
Message-ID: <326699.c2453285890@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2453285890
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wait. I've updated upstream's latest preview tag, (hopefully) applied the correct RPATH changes, and made a ton of overrides for build options similar to the current SDL2 package

> Configure warns about some things that are still missing:
> 
> ```
> -- Could NOT find OpenGL (missing: OPENGL_opengl_LIBRARY OPENGL_glx_LIBRARY OPENGL_INCLUDE_DIR)
> [...]
> -- Checking for modules 'wayland-client>=1.18;wayland-egl;wayland-cursor;egl;xkbcommon>=0.5.0'
> --   No package 'egl' found
> [...]
> -- Checking for modules 'libunwind;libunwind-generic'
> --   No package 'libunwind' found
> --   No package 'libunwind-generic' found
> -- Checking for module 'libusb-1.0>=1.0.16'
> --   No package 'libusb-1.0' found
> -- Could NOT find LibUSB (missing: LibUSB_LIBRARY LibUSB_INCLUDE_PATH) (found version "LibUSB_VERSION-NOTFOUND")
> ```

Is there any example project similar to what you're compiling here we could add to passthru.tests? Would probably help in not tripping this for any future dependency changes

> Can we get them working? (Though I don't think sdl2 runs them either, so 🤷‍♀️)

Two are still broken, but I've left the option there for when we eventually figure out how to
