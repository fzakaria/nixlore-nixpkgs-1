From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval failure: python3Packages.pyglet hardcodes glibc dependency even on non-Linux platforms
Date: Thu, 08 May 2025 17:43:57 +0000
Message-ID: <368061.c2863812539@nixpkgs.nixlore.dev>
In-Reply-To: <368061@nixpkgs.nixlore.dev>
References: <368061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368061#issuecomment-2863812539
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: #400427 marked `pyglet` as Linux-only for now. It also changed `libGL` and `libGLU` to `null` on macOS, which causes additional eval failures if you try and force it to build anyway. Here's the new version of the workaround I was doing, in case it's helpful to anyone:
```nix
(pyglet.override {
    glibc = "<dummy>";
    libGL = "<dummy>";
    libGLU = "<dummy>";
}).overridePythonAttrs (old: {
    postPatch = builtins.replaceStrings [
        "<dummy>/lib/libc.dylib.6"
        "<dummy>/lib/libGL.dylib"
        "<dummy>/lib/libGLU.dylib"
    ] [
        "/usr/lib/libc.dylib"
        "/System/Library/Frameworks/OpenGL.framework/Libraries/libGL.dylib"
        "/System/Library/Frameworks/OpenGL.framework/Libraries/libGLU.dylib"
    ] (old.postPatch or "");
    meta = removeAttrs old.meta ["platforms"];
})
```
