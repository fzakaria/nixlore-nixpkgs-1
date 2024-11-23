From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp does not start under Wayland
Date: Sat, 23 Nov 2024 19:41:04 +0000
Message-ID: <340299.c2495633209@nixpkgs.nixlore.dev>
In-Reply-To: <340299@nixpkgs.nixlore.dev>
References: <340299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340299#issuecomment-2495633209
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm having the same problem. Unstable does not fix it for me.
(Nixos 24.05, Gnome with wayland)

using sdrpp from 24.05:
```fish
> nix shell nixpkgs#sdrpp
> sdrpp
[23/11/2024 20:28:17.000] [INFO] SDR++ v1.1.0-unstable-2024-01-22
[23/11/2024 20:28:17.000] [WARN] Root directory /home/axo/.config/sdrpp does not exist, creating it
[23/11/2024 20:28:17.000] [INFO] Loading config
[23/11/2024 20:28:17.000] [WARN] Config file '/home/axo/.config/sdrpp/config.json' does not exist, creating it
[23/11/2024 20:28:17.000] [ERROR] Glfw Error 65544: Wayland: Failed to load libwayland-client
Segmentation fault (core dumped)
```

using unstable:
```fish
> nix shell github:nixos/nixpkgs/nixos-unstable#sdrpp
> sdrpp
[23/11/2024 20:36:16.000] [INFO] SDR++ v1.1.0-unstable-2024-01-22
[23/11/2024 20:36:16.000] [INFO] Loading config
[23/11/2024 20:36:16.000] [ERROR] Config file '/home/axo/.config/sdrpp/config.json' is corrupted, resetting it: [json.exception.parse_error.101] parse error at line 1, column 1: syntax error while parsing value - unexpected end of input; expected '[', '{', or a literal
[23/11/2024 20:36:16.000] [ERROR] Glfw Error 65542: EGL: Library not found
[23/11/2024 20:36:16.000] [INFO] OpenGL 3.0 was not supported
[23/11/2024 20:36:16.000] [ERROR] Glfw Error 65542: EGL: Library not found
[23/11/2024 20:36:16.000] [INFO] OpenGL 3.1 ES was not supported
[23/11/2024 20:36:16.000] [ERROR] Glfw Error 65542: EGL: Library not found
[23/11/2024 20:36:16.000] [INFO] OpenGL 2.1 was not supported
[23/11/2024 20:36:16.000] [ERROR] Glfw Error 65548: Wayland: The platform does not support setting the window icon
```

seems to be a different error, but it does not start nonetheless.
