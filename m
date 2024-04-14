From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Nix package produces an invalid dev include directory
Date: Sun, 14 Apr 2024 20:49:14 +0000
Message-ID: <300092.c2054180519@nixpkgs.nixlore.dev>
In-Reply-To: <300092@nixpkgs.nixlore.dev>
References: <300092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300092#issuecomment-2054180519
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen many packages have subdirs in `include`, which I assume means you should use pkg-config to get the variables needed. Also this issue should not be in nixpkgs but in nix but no need to move it there because there's no bug, just a thing that has to be fixed in the build system.

Example of an another package using a subdir in include `libgdata`
```
prefix=/nix/store/svml5c4nia9s1yfbljkx004pqavadjpk-libgdata-0.18.1
includedir=/nix/store/yixn214xnn6r4psjx1zivm20sz5in7v2-libgdata-0.18.1-dev/include
libdir=${prefix}/lib

exec_prefix=${prefix}
goa_enabled=true

Name: libgdata
Description: GData client library
Version: 0.18.1
Requires: gobject-2.0, glib-2.0 >=  2.44.0, gio-2.0 >=  2.44.0, gio-unix-2.0, json-glib-1.0 >=  0.15, libxml-2.0, libsoup-2.4 >=  2.42.0, goa-1.0 >=  3.8
Requires.private: gthread-2.0, gcr-base-3
Libs: -L${libdir} -lgdata
Cflags: -I${includedir}/libgdata
```
