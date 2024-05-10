From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: enable introspection on cross
Date: Fri, 10 May 2024 18:56:03 +0000
Message-ID: <309309.c2105118687@nixpkgs.nixlore.dev>
In-Reply-To: <309309@nixpkgs.nixlore.dev>
References: <309309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309309#issuecomment-2105118687
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to have broken cross compilation to big-endian platforms:
> 
> ```
> /nix/store/xxgjhia4jhnx9910vb7iw1cm9l6qwfd4-qemu-8.2.3/bin/qemu-ppc64: error while loading shared libraries: /build/glib-2.80.0/build/glib/libglib-2.0.so.0: ELF file data encoding not little-endian
> Command '['/nix/store/054wr9piy48ww123yn2pcbkcsnvlx3fg-gobject-introspection-wrapped-1.80.1-dev/bin/g-ir-scanner-qemuwrapper', '/build/glib-2.80.0/build/tmp-introspectiyhf5flt/GLib-2.0', '--introspect-dump=/build/glib-2.80.0/build/tmp-introspectiyhf5flt/functions.txt,/build/glib-2.80.0/build/tmp-introspectiyhf5flt/dump.xml']' returned non-zero exit status 127.
> ```
> 
> I have no idea what's going on. I tested from aarch64-linux to ppc64 and mips64.

Has there been a similar issue in other gir packages? like `json-glib`?

I saw this which could be related but if not then we can still reuse the conditional
> # comments in build-aux/meson/gen_location_variants.py suggest that location de/serialization doesn't normalize for endianness
`, withIntrospection ? stdenv.buildPlatform.isLittleEndian == stdenv.hostPlatform.isLittleEndian`
in https://github.com/NixOS/nixpkgs/pull/251956

https://gitlab.gnome.org/GNOME/libgweather/-/blob/main/build-aux/meson/gen_locations_variant.py?ref_type=heads#L208
