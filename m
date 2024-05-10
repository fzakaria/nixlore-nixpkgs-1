From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: lyssa
Date: Fri, 10 May 2024 16:36:15 +0000
Message-ID: <310636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310636
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Lyssa is a native music player designed to be an aesthetic addition for every desktop. 

![image](https://github.com/NixOS/nixpkgs/assets/53050011/6db9fe12-9feb-40d2-a916-122a3e9f3392)

**Metadata**

* homepage URL: https://github.com/cococry/lyssa
* source URL: https://github.com/cococry/lyssa
* license: none
* platforms: linux

Below is a small start derivation, which build, but encounter the following error at startup:
```
Lyssa: [ERROR]: Failed to create GLFW window 'Lyssa Music Player'.
[LEIF ERROR]: Failed to initialize Glad.
[1]    659628 segmentation fault (core dumped)  /nix/store/rywlxd660w044n3n3dq316g368l1fx3v-lyssa/bin/lyssa
```

```nix
{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  taglib,
  glfw,
  cglm,
  libclipboard,
  libxcb,
  makeWrapper,
  python3Packages,
  libGL
}:
stdenv.mkDerivation {
  name = "lyssa";
  src = fetchFromGitHub {
    owner = "cococry";
    repo = "lyssa";
    rev = "a7ebb786b005d9f716dfa99869e29660ca14c749";
    hash = "sha256-jJx7V/ru6quvZhqkVK3OGguH81882fQXNdpLVp+g5sk=";
  };

  buildInputs = [ glfw cglm libclipboard libxcb libGL ];
  nativeBuildInputs = [ pkg-config taglib makeWrapper ];

  postFixup = ''
    wrapProgram $out/bin/lyssa \
      --prefix PATH ${python3Packages.glad}/bin/glad
  '';

  installPhase = ''
    mkdir -p $out/{bin,share/{applications,icons}}

    cp bin/lyssa $out/bin/lyssa
    cp Lyssa.desktop $out/share/applications
    cp -r logo $out/share/icons/lyssa
  '';
}
```

alongside the `libclipboard` dependency:

```nix
{
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  libxcb,
  libXau,
  libXdmcp,
  lib
}:
stdenv.mkDerivation (finalAttrs: {
  name = "libclipboard";
  version = "1.1";

  src = fetchFromGitHub {
    owner = "jtanx";
    repo = "libclipboard";
    rev = "v${finalAttrs.version}";
    hash = "sha256-553hNG8QUlt/Aff9EKYr6w279ELr+2MX7nh1SKIklhA=";
  };

  buildInputs = [ libxcb libXau libXdmcp ];
  nativeBuildInputs = [ cmake pkg-config ];

  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
  outputs = [ "out" "dev" ];

  meta = {
    description = "Lightweight cross-platform clipboard library";
    platforms = lib.platforms.unix;
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.sigmanificient ];
  };
})
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310636
