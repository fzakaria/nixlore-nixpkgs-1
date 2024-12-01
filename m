From: "bendanm" <bendanm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: orca-slicer-2.2.0
Date: Sun, 01 Dec 2024 13:03:27 +0000
Message-ID: <360342.c2509759493@nixpkgs.nixlore.dev>
In-Reply-To: <360342@nixpkgs.nixlore.dev>
References: <360342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360342#issuecomment-2509759493
X-GitHub-Login: bendanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue...

I tried:
```
environment.systemPackages = with pkgs; [
  (orca-slicer.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ [ webkitgtk_4_1 ];
  }))
];
```

This successfully builds, but it crashes:
```
└─$ orca-slicer
(process:7520): libsoup-ERROR **: 21:40:41.470: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
zsh: trace trap (core dumped)  orca-slicer
```

I then tried swapping `webkitgtk_4_0` with `webkitgtk_4_1` using:
```
environment.systemPackages = with pkgs; [
  (orca-slicer.overrideAttrs (oldAttrs: {
    buildInputs = filter (p: p != webkitgtk_4_0) oldAttrs.buildInputs ++ [ webkitgtk_4_1 ];
  }))
];
```

However, this failed during the build process:
```
[100%] Linking CXX executable orca-slicer
/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: cannot find -lwebkit2gtk-4.0: No such file or directory
collect2: error: ld returned 1 exit status
```

With that error, I deduced it might be related to `patchs/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch` and tried building with an updated line 26 to read `target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.1")`. While this allowed it to build successfully, it still had the same error:
```
(process:428718): libsoup-ERROR **: 23:41:53.994: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
```

As an intelligent ape skilled at hitting things with a stick, I think I've reached the edges of my knowledge. Until I have time to go through the NixOS packaging tutorials, I'm unsure how much more progress I can make.

Hopefully, these details help clarify what doesn't work.
