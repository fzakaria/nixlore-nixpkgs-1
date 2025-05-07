From: "matteobongio" <matteobongio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jogl: missing Vec3f class
Date: Wed, 07 May 2025 11:57:19 +0000
Message-ID: <404898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404898
X-GitHub-Login: matteobongio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have some java code that uses jogl for my computer graphics and visualization class, when I try to do `import com.jogamp.opengl.math.Vec3f;`, I get an error.

I ran `jar tf jogl-all.jar `, and I found that the Vec3f class is missing.

### Steps to reproduce

flake.nix
```
{
  description = "";
  inputs =
    {
      nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    };
  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in
    {
      devShells.${system}.default =
        pkgs.mkShell
          {
            nativeBuildInputs = with pkgs; [
              jdk
              jogl
              jdt-language-server
              libGL
              xorg.libXxf86vm
              glslls
            ];
            shellHook = ''
              export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.lib.makeLibraryPath [ pkgs.libGL pkgs.xorg.libXxf86vm]}:${pkgs.jogl}/share/java/
              export JARDIR="${pkgs.jogl}/share/java/"
              echo ${pkgs.xorg.libXxf86vm}
              echo $LD_LIBRARY_PATH
              '';
          };
          
    };
}
```
compile_and_run.sh
```
#!/usr/bin/env bash

javac -cp "$JARDIR/gluegen-rt.jar:$JARDIR/jogl-all.jar:./jars/joml-1.10.8.jar" *.java
java -cp "./jars/joml-1.10.8.jar:$JARDIR/gluegen-rt.jar:$JARDIR/gluegen-rt-natives-linux-amd64.jar:$JARDIR/jogl-all.jar:$JARDIR/jogl-all-natives-linux-amd64.jar:." Main $@
```
### Expected behaviour

Import the Vec3f class

### Screenshots

_No response_

### Relevant log output
```console
Camera.java:5: error: cannot find symbol
import com.jogamp.opengl.math.Vec3f;
                             ^
  symbol:   class Vec3f
  location: package com.jogamp.opengl.math
Camera.java:23: error: cannot find symbol
    Vec3f view = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
    ^
  symbol:   class Vec3f
  location: class Camera
Camera.java:23: error: cannot find symbol
    Vec3f view = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
                     ^
  symbol:   class Vec3f
  location: class Camera
Camera.java:26: error: cannot find symbol
    Vec3f center = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
    ^
  symbol:   class Vec3f
  location: class Camera
Camera.java:26: error: cannot find symbol
    Vec3f center = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
                       ^
  symbol:   class Vec3f
  location: class Camera
Camera.java:29: error: cannot find symbol
    Vec3f up = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
    ^
  symbol:   class Vec3f
  location: class Camera
Camera.java:29: error: cannot find symbol
    Vec3f up = new Vec3f(scanner.nextFloat(), scanner.nextFloat(), scanner.nextFloat());
                   ^
  symbol:   class Vec3f
  location: class Camera
7 errors
view coordinates: 
Exception in thread "main" java.lang.NoClassDefFoundError: com/jogamp/opengl/math/Vec3f
	at Camera.read(Camera.java:23)
	at MainView.<init>(MainView.java:27)
	at OpenGLManager.<init>(OpenGLManager.java:58)
	at Main.main(Main.java:8)
Caused by: java.lang.ClassNotFoundException: com.jogamp.opengl.math.Vec3f
	at java.base/jdk.internal.loader.BuiltinClassLoader.loadClass(BuiltinClassLoader.java:641)
	at java.base/jdk.internal.loader.ClassLoaders$AppClassLoader.loadClass(ClassLoaders.java:188)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:526)
	... 4 more
X11Util.Display: Shutdown (JVM shutdown: true, open (no close attempt): 1/1, reusable (open, marked uncloseable): 0, pending (open in creation order): 1)
X11Util: Open X11 Display Connections: 1
X11Util: Open[0]: NamedX11Display[:0, 0x7f44906a8460, refCount 1, unCloseable false]
```
### Additional context

_No response_

### System metadata

/nix/store/zfc0f4sx6s6lk86smi18n2xr6afj91z8-libXxf86vm-1.1.6
:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib:/nix/store/zfc0f4sx6s6lk86smi18n2xr6afj91z8-libXxf86vm-1.1.6/lib:/nix/store/4xylv5aip5s7w45rbz2j6wcrvnqbvrgn-jogl-2.4.0/share/java/:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib:/nix/store/zfc0f4sx6s6lk86smi18n2xr6afj91z8-libXxf86vm-1.1.6/lib:/nix/store/4xylv5aip5s7w45rbz2j6wcrvnqbvrgn-jogl-2.4.0/share/java/
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/lzml2qh553njgdalw5cbbc208vwachr6-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404898
