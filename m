From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Wed, 30 Jul 2025 18:10:28 +0000
Message-ID: <396295.c3137362600@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-3137362600
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. They're not actually in Linux ELF `.so` format - they just have that filename extension for some reason. They're Mach-O files, like they're supposed to be - sorta. If I look at the ones from the official release, they're classified as 'loadable bundles' rather than normal dylibs[^bundlediff], but that makes sense for plugins. If I look at the ones produced by this derivation, though, they're flagged as being full executables in their own right. They even have `main` functions!

```console
$ # A normal library looks like this:
$ file /nix/store/ickjwia7gqgkcxgk8w2xqfnagys2si6c-lua-5.1.5/lib/liblua.dylib
/nix/store/ickjwia7gqgkcxgk8w2xqfnagys2si6c-lua-5.1.5/lib/liblua.dylib: Mach-O 64-bit dynamically linked shared library x86_64
$ # This is a plugin from the official MeshLab release:
$ file /Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so
/Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so: Mach-O 64-bit bundle x86_64
$ # And this is one from this derivation:
$ nix build 'github:yzx9/nixpkgs/feature/meshlab-darwin#meshlab'
$ file result/Applications/meshlab.app/Contents/PlugIns/libdecorate_background.so
result/Applications/meshlab.app/Contents/PlugIns/libdecorate_background.so: Mach-O 64-bit executable x86_64
$ # Wait, really? An executable?
$ nm -U result/Applications/meshlab.app/Contents/PlugIns/libdecorate_background.so
0000000100003048 D _DOCSTRING
0000000100003040 d __dyld_private
0000000100000000 T __mh_execute_header
000000010000163a T _main
0000000100001569 T _set_env_prefix
$ # Yep, there's a `main()`… and not much else. What does it do?
$ result/Applications/meshlab.app/Contents/PlugIns/libdecorate_background.so; echo $?
255
$ # Not much. And the official plugin?
$ nm -U /Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so
[…way more symbols than that, none of which are `_main`…]
$ /Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so
zsh: exec format error: /Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so
$ # The list of dependencies is also much longer for the working plugins:
$ otool -L /Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so
/Volumes/MeshLab/MeshLab2023.12.app/Contents/PlugIns/libdecorate_background.so:
	@rpath/libmeshlab-common.dylib (compatibility version 0.0.0, current version 0.0.0)
	@loader_path/../Frameworks/QtOpenGL.framework/Versions/5/QtOpenGL (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/QtWidgets.framework/Versions/5/QtWidgets (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/QtGui.framework/Versions/5/QtGui (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/QtXml.framework/Versions/5/QtXml (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/QtNetwork.framework/Versions/5/QtNetwork (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/QtCore.framework/Versions/5/QtCore (compatibility version 5.15.0, current version 5.15.2)
	@loader_path/../Frameworks/libomp.dylib (compatibility version 5.0.0, current version 5.0.0)
	@rpath/libexternal-glew.dylib (compatibility version 0.0.0, current version 0.0.0)
	/System/Library/Frameworks/OpenGL.framework/Versions/A/OpenGL (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 1300.36.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1319.0.0)
$ otool -L result/Applications/meshlab.app/Contents/PlugIns/libio_base.so
result/Applications/meshlab.app/Contents/PlugIns/libio_base.so:
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```

[^bundlediff]: The difference seems to be that a) you can't link against a bundle, only dynamically load it at runtime; and b) a bundle has a particular program that it expects to be loaded by.
