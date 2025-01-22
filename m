From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: orca-slicer
Date: Wed, 22 Jan 2025 05:46:53 +0000
Message-ID: <375747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375747
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```console
nix build github:nixos/nixos-unstable#orca-slicer
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285943088

### Relevant log output

```console
error: builder for '/nix/store/s4dy5r4717sqi69pd09vir11pryd5m1v-orca-slicer-v2.2.0-unstable-2025-01-06.drv' failed with exit code 2;
       last 25 log lines:
       > /build/source/src/slic3r/GUI/HttpServer.hpp: In constructor 'Slic3r::GUI::HttpServer::IOServer::IOServer(Slic3r::GUI::HttpServer&)':
       > /build/source/src/slic3r/GUI/HttpServer.hpp:122: error: 'io_service' was not declared in this scope
       >   122 |         IOServer(HttpServer& server) : server(server), acceptor(io_service, {boost::asio::ip::tcp::v4(), server.port}) {}
       > In file included from /build/source/src/slic3r/GUI/Widgets/../GUI_App.hpp:26,
       >                  from /build/source/src/slic3r/GUI/Widgets/FanControl.cpp:5:
       > /build/source/src/slic3r/GUI/HttpServer.hpp:118: error: 'io_service' in namespace 'boost::asio' does not name a type; did you mean 'use_service'?
       >   118 |         boost::asio::io_service            io_service;
       > /build/source/src/slic3r/GUI/HttpServer.hpp: In constructor 'Slic3r::GUI::HttpServer::IOServer::IOServer(Slic3r::GUI::HttpServer&)':
       > /build/source/src/slic3r/GUI/HttpServer.hpp:122: error: 'io_service' was not declared in this scope
       >   122 |         IOServer(HttpServer& server) : server(server), acceptor(io_service, {boost::asio::ip::tcp::v4(), server.port}) {}
       > In file included from /build/source/src/slic3r/GUI/GUI_App.hpp:26,
       >                  from /build/source/src/slic3r/GUI/Plater.hpp:22,
       >                  from /build/source/src/slic3r/GUI/AmsMappingPopup.hpp:29,
       >                  from /build/source/src/slic3r/GUI/Widgets/AMSControl.hpp:10,
       >                  from /build/source/src/slic3r/GUI/Widgets/AMSControl.cpp:1:
       > /build/source/src/slic3r/GUI/HttpServer.hpp:118: error: 'io_service' in namespace 'boost::asio' does not name a type; did you mean 'use_service'?
       >   118 |         boost::asio::io_service            io_service;
       > /build/source/src/slic3r/GUI/HttpServer.hpp: In constructor 'Slic3r::GUI::HttpServer::IOServer::IOServer(Slic3r::GUI::HttpServer&)':
       > /build/source/src/slic3r/GUI/HttpServer.hpp:122: error: 'io_service' was not declared in this scope
       >   122 |         IOServer(HttpServer& server) : server(server), acceptor(io_service, {boost::asio::ip::tcp::v4(), server.port}) {}
       > make[2]: *** [src/slic3r/CMakeFiles/libslic3r_gui.dir/build.make:511: src/slic3r/CMakeFiles/libslic3r_gui.dir/GUI/Widgets/TempInput.cpp.o] Error 1
       > make[2]: *** [src/slic3r/CMakeFiles/libslic3r_gui.dir/build.make:543: src/slic3r/CMakeFiles/libslic3r_gui.dir/GUI/Widgets/FanControl.cpp.o] Error 1
       > make[2]: *** [src/slic3r/CMakeFiles/libslic3r_gui.dir/build.make:527: src/slic3r/CMakeFiles/libslic3r_gui.dir/GUI/Widgets/AMSControl.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1513: src/slic3r/CMakeFiles/libslic3r_gui.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/s4dy5r4717sqi69pd09vir11pryd5m1v-orca-slicer-v2.2.0-unstable-2025-01-06.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nullcube/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nullcube/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nullcube/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nullcube/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nullcube/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s45cr5pmmg81v1pms4la9ziq5w799afs-lix-2.91.1/share`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`


### Notify maintainers

@zhaofengli @ovlach @pinpox @liberodark 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375747
