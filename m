From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLFW 3.4 does not work correctly with wayland
Date: Tue, 28 May 2024 21:45:32 +0000
Message-ID: <315397.c2136160675@nixpkgs.nixlore.dev>
In-Reply-To: <315397@nixpkgs.nixlore.dev>
References: <315397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315397#issuecomment-2136160675
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We maybe should make this into a broader tracking issue for the glfw fallout.

There's a `libwayland-client` issue encountered in https://github.com/NixOS/nixpkgs/pull/303682/commits/a4ebe70f13c1f9d422d73bfab8fdbd203d4d64b7:

```"
❯ unset DISPLAY
~ 
❯ nix run github:NixOS/nixpkgs/master#tracy
Error 65544: Wayland: Failed to load libwayland-client
terminate called without an active exception
Aborted (core dumped)
```

There are variants of "the platform does not support setting ..." error:

- https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002562523 and https://github.com/NixOS/nixpkgs/pull/310073
- ```
  ❯ nix run github:NixOS/nixpkgs/a4ebe70f13c1f9d422d73bfab8fdbd203d4d64b7#tracy
  Error 65548: Wayland: The platform does not support setting the window position
  Failed to initialize OpenGL loader!
  Segmentation fault (core dumped)
  ```


EDIT(2024-05-29): tracy was actually only crashing because it couldn't load libGL:

```
❯ echo $LD_LIBRARY_PATH 
/nix/store/jz3vvf4nsyirb25rh9dbhksm4gq6wybb-libglvnd-1.7.0/lib
❯ tracy
Error 65548: Wayland: The platform does not support setting the window position
Error 65548: Wayland: The platform does not support setting the window icon
❯ echo $?
0
```
