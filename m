From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Thu, 22 Aug 2024 00:36:44 +0000
Message-ID: <336069.c2303351571@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2303351571
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshirshov Setting the frontend to `WebGpu` also causes my WezTerm to crash.

The workaround is to set the following in the `~/.wezterm.lua` configuration.
```Lua
front_end = "WebGpu",
enable_wayland = false,
```

Frontend `WebGpu` without disabling Wayland crashes even in [my pinned version](https://github.com/NixOS/nixpkgs/issues/334650#issuecomment-2291984849). I guess `OpenGL` was still the standard back then and it didn't have the above bug with font rendering.
