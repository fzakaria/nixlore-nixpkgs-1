From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.f3d: 2.4.0 -> 2.5.0
Date: Sun, 07 Jul 2024 20:56:59 +0000
Message-ID: <324022.c2212574465@nixpkgs.nixlore.dev>
In-Reply-To: <324022@nixpkgs.nixlore.dev>
References: <324022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324022#issuecomment-2212574465
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried 
```nix
# vtk is compiled with EGL support, which is the condition in f3d to go headless
postPatch = lib.optionalString (!enableHeadless) ''
  substituteInPlace application/CMakeLists.txt \
    --replace-fail \
      'target_compile_definitions(f3d PRIVATE F3D_HEADLESS_BUILD)' \
      '# target_compile_definitions(f3d PRIVATE F3D_HEADLESS_BUILD)'
'';
```
but that caused f3d to render a black window on gnome. nvtop indicates that it indeed does render the view, but nothing is presented to the screen. This may be a wayland issue, see https://github.com/f3d-app/f3d/issues/1416.  The upstream CI is pretty particular on what flags it provides to VTK
