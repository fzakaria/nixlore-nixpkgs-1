From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime failure: tracy
Date: Mon, 27 May 2024 22:43:13 +0000
Message-ID: <308220.c2134114170@nixpkgs.nixlore.dev>
In-Reply-To: <308220@nixpkgs.nixlore.dev>
References: <308220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308220#issuecomment-2134114170
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted hacky workaround from [here](https://discourse.nixos.org/t/how-can-i-resolve-this-libwayland-client-glfw-wayland-error/33824/3)
```
nix-shell -p "tracy.overrideAttrs(x: y: { shellHook = ''
                                                    export LD_LIBRARY_PATH=\${pkgs.wayland}/lib:\$LD_LIBRARY_PATH
                                                    '';})" --pure
```
This changes error to
```
$ tracy
Error 65542: GLX: Failed to load GLX
terminate called without an active exception
Aborted (core dumped)
```
Progress?
