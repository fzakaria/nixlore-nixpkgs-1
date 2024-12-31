From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 08:32:38 +0000
Message-ID: <369588.c2566239991@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566239991
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what you have
```
Info: creating stash file /private/tmp/nix-build-openscad-2021.01.drv-0/source/.qmake.stash
Project MESSAGE: If you're building a development binary, consider adding CONFIG+=experimental
Project MESSAGE: Automatically searching for libraries in /usr/local. To override, use qmake OPENSCAD_LIBDIR=<prefix>
Project MESSAGE: Using QOpenGLWidget
otool: error: '/usr/local/lib/libboost_thread*': No such file or directory
Project MESSAGE: Using libstdc++
Project WARNING: Disabling C++14 since libstdc++ dependencies were found
Project MESSAGE: cairo enabled
Project MESSAGE: 3MF Import/Export enabled API 2.0
Running phase: buildPhase
```
this is what I have
```
Info: creating stash file /private/tmp/nix-build-openscad-2021.01.drv-0/source/.qmake.stash
Project MESSAGE: If you're building a development binary, consider adding CONFIG+=experimental
Project MESSAGE: Using QOpenGLWidget
Project MESSAGE: Using C++14
Project MESSAGE: cairo enabled
Project MESSAGE: 3MF Import/Export enabled API 2.0
Running phase: buildPhase
```
things jumping out are lines with `/usr/local` and the fact your build is using `libstdc++`.
can you try with `sandbox = relaxed` in `/etc/nix/nix.conf` then as root run `launchctl kickstart -k system/org.nixos.nix-daemon` and try again?
