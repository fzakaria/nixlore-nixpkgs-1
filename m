From: "0x50F1A" <0x50F1A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cava`: Cava is built without SDL and OpenGL Support
Date: Sat, 15 Jun 2024 20:07:50 +0000
Message-ID: <320129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320129
X-GitHub-Login: 0x50F1A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Per the [Cava Config File](https://github.com/karlstav/cava/blob/master/example_files/config), `cava` should be able to output to a graphical context, for desktop instead of terminal usage:

> Output method. Can be 'ncurses', 'noncurses', 'raw', 'noritake', 'sdl' or 'sdl_glsl'. 
'noncurses' (default) uses a buffer and cursor movements to only print changes from frame to frame in the terminal. Uses less resources and is less prone to tearing (vsync issues) than 'ncurses'.
'raw' is an 8 or 16 bit (configurable via the 'bit_format' option) data stream of the bar heights that can be used to send to other applications. 'raw' defaults to 200 bars, which can be adjusted in the 'bars' option above.
'noritake' outputs a bitmap in the format expected by a Noritake VFD display in graphic mode. It only support the 3000 series graphical VFDs for now.
'sdl' uses the Simple DirectMedia Layer to render in a graphical context. 'sdl_glsl' uses SDL to create an OpenGL context. Write your own shaders or use one of the predefined ones.

However, the `nixpkgs` distribution of cava seems to not build opengl support:

```console
-> cava
Error loading config. cava was built without opengl support, install opengl dev files and run make clean && ./configure && make again
```

It is also built without SDL support:

```console
-> cava
Error loading config. cava was built without sdl support, install sdl dev files and run make clean && ./configure && make again
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. environment.systemPackages = [pkgs.cava];
2. Add:
```
[output]
method = sdl_glsl 
```
or `method = sdl` to the config file
3. Run `cava` 

### Expected behavior
Cava should launch into a graphical context

### Notify maintainers

@offline @mirrexagon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1`
 - nixpkgs: `/nix/store/8x9z340mjwkv8l4fszz8ng1fl681pi7r-dydg48djlykksz8cxq0xjplyxpa9pvf4-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320129
