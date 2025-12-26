From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl fails to precompile / Graphics wont work
Date: Fri, 26 Dec 2025 17:13:41 +0000
Message-ID: <350790.c3693127559@nixpkgs.nixlore.dev>
In-Reply-To: <350790@nixpkgs.nixlore.dev>
References: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790#issuecomment-3693127559
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

welp I come back here to report the same issue. since I opened this PR, the `julia.withPackages` has been reworked (ref - https://github.com/NixOS/nixpkgs/pull/433332) but GLMakie fails to compile when added to `withPackages`:

```
pkgs.julia.withPackages.override
    {
        augmentedRegistry = pkgs.callPackage ./nix/registry.nix { };
    }
    [
        "GLMakie"
    ];
```

```
julia-depot> ┌ Warning:     OpenGL/GLFW wasn't loaded correctly or couldn't be initialized.
julia-depot> │     This likely means, you're on a headless server without having OpenGL support setup correctly.
julia-depot> │     Have a look at the troubleshooting section in the readme:
julia-depot> │     https://github.com/MakieOrg/Makie.jl/tree/master/GLMakie#troubleshooting-opengl.
julia-depot> └ @ GLMakie /nix/store/3ylf8hp99rdsih04dxxvdrjydsj2rj5i-julia-depot/depot/packages/GLMakie/vdrwE/src/gl_backend.jl:4
julia-depot> ERROR: LoadError: InitError: Exception[GLFW.GLFWError(65550, "X11: The DISPLAY environment variable is missing"), ErrorException("glfwInit failed")]
```

So I set `makeWrapperArgs = "--set DISPLAY 0";` in override but got

```
julia-depot> ERROR: LoadError: InitError: Exception[GLFW.GLFWError(65550, "X11: Failed to open display 0"), ErrorException("glfwInit failed")]
``` 

Idk what to do further.
