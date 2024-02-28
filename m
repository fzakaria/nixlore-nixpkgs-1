From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Wed, 28 Feb 2024 10:54:12 +0000
Message-ID: <284996.c1968726814@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1968726814
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hayajiro after updating my system, I'm getting the same error. It was working with nixpkgs form a few days or weeks ago. I was using my flake before which worked fine aswell but is now also getting this error. Maybe it can be useful to narrow down the problem
```
nix run 'github:pinpox/ondsel-nix' 
```
For me ondsel shows the loading screen banner but crashes before the rest of the UI gets loaded with this error:
```
❯ nix run 'github:pinpox/ondsel-nix'
Ondsel 2024.1.0, Libs: 2024.1.0R35694 (Git)
© FreeCAD team and Ondsel Inc., 2001-2024
Ondsel ES is based on the FreeCAD project and released under the terms of the LGPL2.1+ License.
Ondsel ES wouldn't be possible without the FreeCAD community.
      ###          #           #    ##### #####
     #   #         #           #    #     #
     #   # ###   ### #### #### #    #     #
     #   # #  # #  # #    #    #    ####  #####
     #   # #  # #  # #### ###  #    #         #
     #   # #  # #  #    # #    #    #         #
      ###  #  # #### #### #### ##   ##### #####

(qt.qpa.plugin) Could not find the Qt platform plugin "wayland" in ""
MESA-LOADER: failed to open iris: /run/opengl-driver/lib/dri/iris_dri.so: undefined symbol: amdgpu_va_get_start_addr (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: iris
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: undefined symbol: amdgpu_va_get_start_addr (search paths /run/opengl-driver/lib/dri, suffix _dri)
failed to load driver: swrast
WebEngineContext used before QtWebEngine::initialize() or OpenGL context creation failed.
QGLXContext: Failed to create dummy context
Failed to create OpenGL context for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize -1, stencilBufferSize 8, samples 0, swapBehavior QSurfaceFormat::DefaultSwapBehavior, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
/nix/store/b3dv049gvkvcj8j469da8lr1fxfvaqdk-ondsel-extracted/AppRun: line 43: 15007 Aborted                 (core dumped) "${MAIN}" "$@"
```
