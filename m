From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLMakie.jl fails to precompile / Graphics wont work
Date: Wed, 23 Oct 2024 21:03:25 +0000
Message-ID: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to use [GLMakie](https://docs.makie.org/dev/explanations/backends/glmakie) in Julia but it just fails to precompile. I am on the unstable branch so I am using `julia.withPackages` to install GLMakie. The [documentation](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/doc/languages-frameworks/julia.section.md) mentions

> * `precompile`: Whether to run `Pkg.precompile()` on the generated environment.
>
>  This will make package imports faster, but may fail in some cases.
>  For example, there is an upstream issue with `Gtk.jl` that prevents precompilation from working in the Nix build sandbox, because the precompiled code tries to access a display.
>  Packages like this will work fine if you build with `precompile=false`, and then precompile as needed once your environment starts.

So I tried both `precompile = true` and `false`. But none works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add GLMakie with `nix-shell -p 'julia.withPackages [ "GLMakie" ]' --run julia`, it will fail to precompile with the error `LoadError: InitError: Exception[GLFW.GLFWError(65550, "Failed to detect any supported platform"), ErrorException("glfwInit failed")]`
2. now try `nix-shell -p 'julia.withPackages.override { precompile = false; } [ "GLMakie" ]' --run julia`. then run `import Pkg; Pkg.precompile()` and it will still fail to precompile with the error `ERROR: LoadError: GLFWError (API_UNAVAILABLE): EGL: Failed to get EGL display: Success`

### Expected behavior
GLMakie should precompile.

### Additional context
I have enabled OpenGL using
```
hardware.graphics = {
    enable = true;
    enable32Bit = true;
}
```
but still `glxinfo` throws `Error: unable to open display`

### Notify maintainers

@NickCao @joshniemela @thomasjm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350790
